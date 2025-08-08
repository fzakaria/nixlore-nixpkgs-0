From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Fri, 08 Aug 2025 15:00:06 +0000
Message-ID: <432020.rc2263219342@nixpkgs.nixlore.dev>
In-Reply-To: <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev> <432020.patch.7ddd9ce3dd8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#discussion_r2263219342
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -1,30 +1,39 @@
> [...]
> -  src = fetchFromGitHub {
> +let
> +  upstreamSrc = fetchFromGitHub {
>      owner = "google-gemini";
>      repo = "gemini-cli";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-u73aqh7WnfetHj/64/HyzSR6aJXRKt0OXg3bddhhQq8=";
> +    tag = "v0.1.17";

This is the first occurrence of the version
