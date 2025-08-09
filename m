From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Sat, 09 Aug 2025 21:12:21 +0000
Message-ID: <432020.rc2264975900@nixpkgs.nixlore.dev>
In-Reply-To: <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev> <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#discussion_r2264975900
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -8,18 +8,18 @@
> [...]
> +  version = "0.1.15";
>  
>    src = fetchFromGitHub {
>      owner = "google-gemini";
>      repo = "gemini-cli";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-u73aqh7WnfetHj/64/HyzSR6aJXRKt0OXg3bddhhQq8=";
> +    rev = "pull/5336/head";

This is not accepted either, the PR can be updated and then this will broke. A PR is not fixed.

Once again, please use fetchpatch and retrieve from that PR each single commit in here.
