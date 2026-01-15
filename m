From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Thu, 15 Jan 2026 23:24:06 +0000
Message-ID: <478934.rc2696318026@nixpkgs.nixlore.dev>
In-Reply-To: <478934.patch.660fab09e5e5@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev> <478934.patch.660fab09e5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#discussion_r2696318026
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "better-adb-sync";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jb2170";
> +    repo = "better-adb-sync";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
