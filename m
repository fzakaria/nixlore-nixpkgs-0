From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: celeste-classic
Date: Sat, 10 Jan 2026 13:56:44 +0000
Message-ID: <446150.c3732854169@nixpkgs.nixlore.dev>
In-Reply-To: <446150@nixpkgs.nixlore.dev>
References: <446150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446150#issuecomment-3732854169
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> idk how predictable cloudflare is

Yeah, your User-Agent does not work in my network 😃. I think that overriding curl in fetchurl is not possible, it seems to be hardcoded:
```nix
      nativeBuildInputs = [ curl ] ++ nativeBuildInputs;
```
