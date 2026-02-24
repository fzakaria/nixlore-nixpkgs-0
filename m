From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lager
Date: Tue, 24 Feb 2026 07:09:58 +0000
Message-ID: <493431.c3949698328@nixpkgs.nixlore.dev>
In-Reply-To: <493431@nixpkgs.nixlore.dev>
References: <493431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493431#issuecomment-3949698328
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Wait and see" would be easiest.

You can also overlay `lager` with something like

```nix
final: prev:

{
  lager = prev.lager.override { boost = final.boost188; };
}
```
