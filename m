From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop-bin: init at 3.6.2
Date: Sun, 24 May 2026 17:37:53 +0000
Message-ID: <514489.rc3295052014@nixpkgs.nixlore.dev>
In-Reply-To: <514489.rc3294781471@nixpkgs.nixlore.dev>
References: <514489@nixpkgs.nixlore.dev> <514489.rc3294781471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514489#discussion_r3295052014
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop-bin/package.nix b/pkgs/by-name/gi/github-desktop-bin/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +let
> +  cpuName =
> +    {
> +      x86_64 = "x64";
> +      aarch64 = "arm64";
> +    }
> +    .${stdenvNoCC.hostPlatform.parsed.cpu.name};

? this package doesn't eval anyways because of meta.platforms, right?
