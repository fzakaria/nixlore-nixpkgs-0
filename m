From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: 1.2.0 -> 1.4.0
Date: Sat, 07 Mar 2026 09:48:24 +0000
Message-ID: <496523.rc2899430010@nixpkgs.nixlore.dev>
In-Reply-To: <496523.patch.17c16e53af43@nixpkgs.nixlore.dev>
References: <496523@nixpkgs.nixlore.dev> <496523.patch.17c16e53af43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496523#discussion_r2899430010
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
> @@ -38,17 +39,17 @@ let
>      ];
>    };
>  in
> -buildGoModule (finalAttrs: {
> +buildGoModule.override { go = go_1_26; } (finalAttrs: {

```suggestion
buildGo126Module (finalAttrs: {
```
