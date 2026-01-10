From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracecompass: init at 11.2.0
Date: Sat, 10 Jan 2026 21:02:24 +0000
Message-ID: <478786.rc2678981741@nixpkgs.nixlore.dev>
In-Reply-To: <478786.patch.2697b466c21b@nixpkgs.nixlore.dev>
References: <478786@nixpkgs.nixlore.dev> <478786.patch.2697b466c21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478786#discussion_r2678981741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +  pname = "tracecompass";
> +  inherit version;
> +
> +  # Use the upstream RCP release tarball; building Trace Compass from source
> +  # would require a much heavier Eclipse/Tycho build pipeline.
> +  src = fetchurl {
> +    url = "https://download.eclipse.org/tracecompass/releases/${version}/rcp/${archiveName}";
> +    sha256 = "sha256-QNJAJkgpV8v94IJx/jnQQ5HhX0kuASET3ywa/nfhsEs=";

```suggestion
    hash = "sha256-QNJAJkgpV8v94IJx/jnQQ5HhX0kuASET3ywa/nfhsEs=";
```
