From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Fri, 05 Dec 2025 11:01:20 +0000
Message-ID: <428369.rc2592279769@nixpkgs.nixlore.dev>
In-Reply-To: <428369.rc2589800354@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.rc2589800354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2592279769
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/cpm-dependencies.nix b/pkgs/by-name/tr/tracy/cpm-dependencies.nix
> @@ -0,0 +1,100 @@
> [...]
> +  # messages like these in the logs:
> +  # CPM: Adding package zstd@1.5.7 (v1.5.7 to /build/source/cpm_source_cache/zstd/dfd2e0b6e613dcf44911302708e636a8aee527d2)
> +  #
> +  # If we pass git into nativeBuildDependencies and disable the no git patch, then the build logs also tell us
> +  # the repository that CPM tries to download the sources from
> +  cpmDeps = [
> +    {
> +      name = "zstd";

As a side note to consider: there will be a separate PR (probably by someone else) to multi-package tracy anyways - that one might also then be a good place to "do it right" and devendor the dependencies...
