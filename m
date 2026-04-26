From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 26 Apr 2026 14:25:19 +0000
Message-ID: <474696.rc3143620544@nixpkgs.nixlore.dev>
In-Reply-To: <474696.r4177020797@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.r4177020797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3143620544
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "shadps4-emu";
> +    repo = "shadps4-qtlauncher";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-D+1X51S3q8ZrjNN66w+MEO5C79VmXmlwbrd72GMh1Ag=";
> +
> +    leaveDotGit = true;

```suggestion
```
