From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sun, 24 May 2026 09:44:54 +0000
Message-ID: <523246.rc3294217597@nixpkgs.nixlore.dev>
In-Reply-To: <523246.rc3294209798@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.rc3294209798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3294217597
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  fetchzip,
> +  autoPatchelfHook,
> +  versionCheckHook,
> +}:
> +
> +let
> +  # Map Nix system strings to Antigravity download naming conventions
> +  platform =

Done! Simplified the logic by using `stdenv.hostPlatform.system` directly.
