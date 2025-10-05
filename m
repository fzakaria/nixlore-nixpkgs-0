From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Darwin stdenvBootstrap fixes 2025-10
Date: Sun, 05 Oct 2025 01:02:39 +0000
Message-ID: <448523.rc2404225830@nixpkgs.nixlore.dev>
In-Reply-To: <448523.rc2404224587@nixpkgs.nixlore.dev>
References: <448523@nixpkgs.nixlore.dev> <448523.rc2404224587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448523#discussion_r2404225830
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -22,7 +22,7 @@
>    supportedSystems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
>    # The platform triples for which we build bootstrap tools.
>    bootstrapConfigs ? [
> -    "aarch64-apple-darwin"
> +    "arm64-apple-darwin"

So I've ended up centralizing what we know here https://github.com/NixOS/nixpkgs/pull/444862#issuecomment-3366730973
