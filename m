From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: BANGERS font
Date: Wed, 10 Sep 2025 05:41:59 +0000
Message-ID: <440946.c3273395726@nixpkgs.nixlore.dev>
In-Reply-To: <440946@nixpkgs.nixlore.dev>
References: <440946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440946#issuecomment-3273395726
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@babubhai01 It does not even require a package request, the `google-fonts` package is what you want.

To only have Bangers font:

```nix
google-fonts.override { fonts = [ "Bangers" ]; }
```
