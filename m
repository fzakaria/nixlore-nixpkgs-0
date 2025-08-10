From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Sun, 10 Aug 2025 04:25:30 +0000
Message-ID: <432020.rc2265108093@nixpkgs.nixlore.dev>
In-Reply-To: <432020.rc2265104938@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev> <432020.rc2265104938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#discussion_r2265108093
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -8,18 +8,18 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "google-gemini";
>      repo = "gemini-cli";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-u73aqh7WnfetHj/64/HyzSR6aJXRKt0OXg3bddhhQq8=";
> +    rev = "pull/5336/head";
> +    hash = "sha256-5Fs0LpimZsChFFM3r0ZezyYHxhMUUNfOqA6QYAuyek8=";
>    };

Don't forget to add `fetchpatch` to the function's inputs.
