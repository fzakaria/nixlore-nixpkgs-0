From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Sun, 27 Sep 2026 14:29:14 +0000
Message-ID: <563138.rc4115705453@nixpkgs.nixlore.dev>
In-Reply-To: <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4115705453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio/package.nix b/pkgs/by-name/nu/nuvio/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +  nativeBuildInputs = [
> +    gradle_9
> +    temurin-bin-17
> +    pkg-config
> +    cmake
> +    # for the vendored player's cmake build
> +    gst_all_1.gstreamer.dev
> +    gst_all_1.gst-plugins-base.dev

Should this not be in buildInputs?
