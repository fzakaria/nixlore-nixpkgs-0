From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Thu, 05 Nov 2026 13:38:02 +0000
Message-ID: <561246.rc4481109901@nixpkgs.nixlore.dev>
In-Reply-To: <561246.rc4300589667@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.rc4300589667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r4481109901
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix b/pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitHub,
> +  dotnetCorePackages,
> +  perl,
> +}:
> +buildDotnetModule (finalAttrs: {
> +  pname = "transmission-api-rpc";
> +  # Upstream doesn't tag releases; this matches the AssemblyName/Version pinned in the fork's own csproj (and what Cleanuparr's PackageReference expects).
> +  version = "1.0.3";

Will this break r-ryantm bot updates?
