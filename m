From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sun, 09 Nov 2025 20:50:50 +0000
Message-ID: <460052.rc2508317907@nixpkgs.nixlore.dev>
In-Reply-To: <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2508317907
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Static site generator for documentation, by the creators of Material for MkDocs";
> +    homepage = "https://zensical.org/docs";

```suggestion

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Static site generator for documentation";
    longDescription = ''
      Zensical is a modern static site generator designed to simplify
      building and maintaining project documentation.  It's built by
      the creators of Material for MkDocs and shares the same core
      design principles and philosophy – batteries included, easy to
      use, with powerful customization options.
    '';
    homepage = "https://zensical.org";
```
