From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Tue, 05 May 2026 07:56:47 +0000
Message-ID: <507754.rc3186844921@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3183879612@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3183879612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3186844921
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,270 @@
> [...]
> +    # - And avoid the auto-updater
> +    patch_json "src-tauri/tauri.conf.json" '
> +      del(.build.beforeBuildCommand) |
> +      .bundle.createUpdaterArtifacts = false |
> +      .bundle.macOS += { signingIdentity: null, hardenedRuntime: false }
> +    '
> +
> +    # Avoid letting tauri try to install deps

> I want to say some of the frontend,the JS/TS stuff. It's been a few weeks, but I can remove and get back to you with an exact answer if you'd like.

Yes it'd be nice please.
