From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell: No modes
Date: Sat, 03 Jan 2026 20:23:53 +0000
Message-ID: <476684.c3707331655@nixpkgs.nixlore.dev>
In-Reply-To: <476684@nixpkgs.nixlore.dev>
References: <476684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476684#issuecomment-3707331655
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: After unrolling the configuration to

```
pkgs.aspell
pkgs.aspellDicts.de
pkgs.aspellDicts.en
pkgs.aspellDicts.en-computers
pkgs.aspellDicts.fr
pkgs.aspellDicts.mi
pkgs.aspellDicts.nb
```

it works. So it looks like `aspellWithDicts` is broken in some way.
