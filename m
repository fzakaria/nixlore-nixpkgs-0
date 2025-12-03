From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Wed, 03 Dec 2025 06:30:03 +0000
Message-ID: <426432.c3605301079@nixpkgs.nixlore.dev>
In-Reply-To: <426432@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#issuecomment-3605301079
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@terrorbyte pick one as main, maybe foks, and then make foks-server inherits its src, vendorHash etc

eg 

```nix
{
stdenv, 
foks 
}: 
buildGoModule {
  inherit (foks) src vendorHash;
}
```
