From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Fri, 15 Aug 2025 12:15:07 +0000
Message-ID: <433364.rc2278887707@nixpkgs.nixlore.dev>
In-Reply-To: <433364.rc2277999939@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.rc2277999939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2278887707
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      infiniband, lustre, memory, network, nfs, process, quadrics, slabs and more
> +      in easy to read format.
> +
> +      The --config option allows specifying a custom configuration file path,
> +      overriding the default search locations.
> +    '';
> +    homepage = "https://sourceforge.net/projects/collectl/";
> +    downloadPage = "https://github.com/sharkcz/collectl/releases";

Then the homepage should be set to the GitHub repo as well.
