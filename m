From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 13 Nov 2025 19:57:09 +0000
Message-ID: <456702.rc2524755893@nixpkgs.nixlore.dev>
In-Reply-To: <456702.r3461446528@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.r3461446528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2524755893
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +  gst_all_1,
> +  makeDesktopItem,
> +  fontconfig,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "deadlock-modmanager";

```suggestion
  pname = "deadlock-mod-manager";
```
Should update the name to match the binary and new repo.
