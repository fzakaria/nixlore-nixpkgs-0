From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol: init at 0.17
Date: Fri, 15 Aug 2025 21:07:27 +0000
Message-ID: <431582.rc2279892945@nixpkgs.nixlore.dev>
In-Reply-To: <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
References: <431582@nixpkgs.nixlore.dev> <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431582#discussion_r2279892945
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      JOL (Java Object Layout) is the tiny toolbox to analyze object layout in
> +      JVMs. These tools are using Unsafe, JVMTI, and Serviceability Agent (SA)
> +      heavily to decode the actual object layout, footprint, and references.
> +      This makes JOL much more accurate than other tools relying on heap dumps,
> +      specification assumptions, etc.
> +    '';
> +    homepage = "https://openjdk.org/projects/code-tools/jol/";
> +    changelog = "https://github.com/openjdk/jol/releases/tag/${version}";

There doesn't seem to be much in the way of actual release notes or changelog [here](https://github.com/openjdk/jol/releases/tag/0.17), but I guess including it anyway does no harm 👍🏻
