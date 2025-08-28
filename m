From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Thu, 28 Aug 2025 20:40:17 +0000
Message-ID: <438016.rc2308496965@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2308496965
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kb-python/package.nix b/pkgs/by-name/kb/kb-python/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  meta = {
> +    description = "Wrapper for kallisto and bustools, used for single-cell RNA-seq pre-processing";
> +    longDescription = ''Kallisto | bustools is a workflow for pre-processing
> +    single-cell RNA-seq data. Pre-processing single-cell RNA-seq involves: (1)
> +    association of reads with their cells of origin, (2) collapsing of reads
> +    according to unique molecular identifiers (UMIs), and (3) generation of
> +    gene or feature counts from the reads to generate a cell x gene matrix
> +    '';

```suggestion
    longDescription = ''
      Kallisto | bustools is a workflow for pre-processing
      single-cell RNA-seq data. Pre-processing single-cell RNA-seq involves: (1)
      association of reads with their cells of origin, (2) collapsing of reads
      according to unique molecular identifiers (UMIs), and (3) generation of
      gene or feature counts from the reads to generate a cell x gene matrix
    '';
```
