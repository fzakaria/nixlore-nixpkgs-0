From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfmixtool: 1.2.1 -> 1.2.2
Date: Mon, 16 Feb 2026 02:42:24 +0000
Message-ID: <490890.rc2810435681@nixpkgs.nixlore.dev>
In-Reply-To: <490890.patch.b1abae774489@nixpkgs.nixlore.dev>
References: <490890@nixpkgs.nixlore.dev> <490890.patch.b1abae774489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490890#discussion_r2810435681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfmixtool/package.nix b/pkgs/by-name/pd/pdfmixtool/package.nix
> @@ -12,13 +12,13 @@
> [...]
>    pname = "pdfmixtool";
> -  version = "1.2.1";
> +  version = "1.2.2";
>  
>    src = fetchFromGitLab {
>      owner = "scarpetta";
>      repo = "pdfmixtool";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
