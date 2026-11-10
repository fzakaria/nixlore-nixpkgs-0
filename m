From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Tue, 10 Nov 2026 01:28:43 +0000
Message-ID: <526979.rc4520067272@nixpkgs.nixlore.dev>
In-Reply-To: <526979.patch.cddc80baa34b@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev> <526979.patch.cddc80baa34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979#discussion_r4520067272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
> @@ -1,31 +1,72 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "marin-m";
>      repo = "vmlinux-to-elf";
> -    rev = "da14e789596d493f305688e221e9e34ebf63cbb8";
> -    hash = "sha256-GVoUIeJeLWCEFzrwiLX2h627ygQ7lX1qMp3hHT5O8O0=";
> +    rev = version;

```suggestion
    tag = version;
```
