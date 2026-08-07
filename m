From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Fri, 07 Aug 2026 16:00:13 +0000
Message-ID: <549889.rc3737065114@nixpkgs.nixlore.dev>
In-Reply-To: <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev> <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#discussion_r3737065114
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -49,15 +44,17 @@ rustPlatform.buildRustPackage {
> [...]
>    meta = {
>      description = "Sigma-based threat hunting and fast forensics timeline generator for Windows event logs";
>      homepage = "https://github.com/Yamato-Security/hayabusa";
> +    changelog = "https://github.com/Yamato-Security/hayabusa/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.agpl3Plus;
>      maintainers = with lib.maintainers; [
>        jk
> +      d3vil0p3r

Adding yourself as a maintainer should be a separate commit
