From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add missing qtimageformats dependency
Date: Mon, 01 Jun 2026 18:01:13 +0000
Message-ID: <526323.rc3336169428@nixpkgs.nixlore.dev>
In-Reply-To: <526323.patch.f63ca3efd9fa@nixpkgs.nixlore.dev>
References: <526323@nixpkgs.nixlore.dev> <526323.patch.f63ca3efd9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526323#discussion_r3336169428
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -40,6 +41,7 @@ mkKdeDerivation {
>      qtsvg
>      qtmultimedia
>      qtnetworkauth
> +    qtimageformats # webp

If I can have one last nitpick, something like "UI uses webp images" would be more useful here.
