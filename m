From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol: init at 0.17
Date: Fri, 15 Aug 2025 21:04:44 +0000
Message-ID: <431582.rc2279889349@nixpkgs.nixlore.dev>
In-Reply-To: <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
References: <431582@nixpkgs.nixlore.dev> <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431582#discussion_r2279889349
X-GitHub-Login: MattSturgeon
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

Nit: we try to format markdown as [one-sentence-per-line](github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line), according to the nixpkgs docs readme.

This makes diffs easier to read and long sentences easier to spot (and reword).

```suggestion
      JOL (Java Object Layout) is the tiny toolbox to analyze object layout in JVMs.
      These tools are using Unsafe, JVMTI, and Serviceability Agent (SA) heavily to decode the actual object layout, footprint, and references.
      This makes JOL much more accurate than other tools relying on heap dumps, specification assumptions, etc.
```
