From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Tue, 27 Jan 2026 18:51:42 +0000
Message-ID: <483356.rc2733387443@nixpkgs.nixlore.dev>
In-Reply-To: <483356.patch.8c38b9355c16@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev> <483356.patch.8c38b9355c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#discussion_r2733387443
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "tauri-asset-gst-plugin";
> +  version = "0.1.0";
> +
> +  # From upstream PR https://github.com/tauri-apps/tauri/pull/14402
> +  src = fetchFromGitHub {
> +    owner = "aaalloc";
> +    repo = "tauri";
> +    rev = "bc502b45a6995aab5687ce3e50b3d218ca5ee105";

The owner was so kind to place a tag on this revision, to prevent accidental removal on branch changes/deletion.
https://github.com/aaalloc/tauri/releases/tag/tauri-gstreamer-plugin
