From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol: init at 0.17
Date: Sat, 16 Aug 2025 13:46:47 +0000
Message-ID: <431582.rc2280438618@nixpkgs.nixlore.dev>
In-Reply-To: <431582.rc2279889349@nixpkgs.nixlore.dev>
References: <431582@nixpkgs.nixlore.dev> <431582.rc2279889349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431582#discussion_r2280438618
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = {
> +    description = "Java Object Layout (JOL)";
> +    longDescription = ''
> +      JOL (Java Object Layout) is the tiny toolbox to analyze object layout in
> +      JVMs. These tools are using Unsafe, JVMTI, and Serviceability Agent (SA)
> +      heavily to decode the actual object layout, footprint, and references.
> +      This makes JOL much more accurate than other tools relying on heap dumps,
> +      specification assumptions, etc.

Thanks, fixed
