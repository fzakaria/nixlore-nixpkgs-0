From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-email: init at 5.5.2
Date: Sun, 23 Nov 2025 04:31:07 +0000
Message-ID: <457641.rc2553767093@nixpkgs.nixlore.dev>
In-Reply-To: <457641.patch.c541710bb2c7@nixpkgs.nixlore.dev>
References: <457641@nixpkgs.nixlore.dev> <457641.patch.c541710bb2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457641#discussion_r2553767093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-credential-email/package.nix b/pkgs/by-name/gi/git-credential-email/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  installPhase = ''
> +    install -D -t $out/bin ${lib.concatStringsSep " " scripts}
> +  '';
> +
> +  meta = rec {
> +    inherit description license;
> +    homepage = "https://github.com/AdityaGarg8/git-credential-email";
> +    changelog = "${homepage}/releases/tag/${src.tag}";

```suggestion
  meta = {
    inherit description license;
    homepage = "https://github.com/AdityaGarg8/git-credential-email";
    changelog = "https://github.com/AdityaGarg8/git-credential-email/releases/tag/${src.tag}";
```
