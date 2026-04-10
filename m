From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 14:29:39 +0000
Message-ID: <508532.rc3064895410@nixpkgs.nixlore.dev>
In-Reply-To: <508532.patch.2d1863901a3d@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.patch.2d1863901a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3064895410
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -159,6 +166,14 @@ stdenv.mkDerivation (finalAttrs: {
>        genericName = "Desktop client for podman";
>        comment = finalAttrs.meta.description;
>        categories = [ "Utility" ];
> +      keywords = [

Why do you add these specific keywords but not some other keywords in the list? I notice some other attributes, e.g. `categories`, are not aligned either.

---

I wonder if you can come up with a way to sync the `.desktop` attributes programmatically so that we are aligned with upstream going forward and don't regress.
