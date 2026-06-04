From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify: Doesn't render CJK characters
Date: Thu, 04 Jun 2026 13:21:10 +0000
Message-ID: <526437.c4622528788@nixpkgs.nixlore.dev>
In-Reply-To: <526437@nixpkgs.nixlore.dev>
References: <526437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526437#issuecomment-4622528788
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I assume so I have configured CJK fonts manually
```nix
{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    noto-fonts-emoji-blob-bin
  ];
}
```
and it renders:
https://github.com/user-attachments/assets/a9932500-f03a-46ff-b17f-95f68c498ff6

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.2, NixOS, 26.05 (Yarara), 26.05.20260429.e030ec4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260407_a37db9d2`
 - channels(root): `"nixos"`
 - channels(alice): `""`
 - nixpkgs: `/nix/store/bsgmj1j8avnhiqmh7b1n5kvfkyszhgfk-source`
