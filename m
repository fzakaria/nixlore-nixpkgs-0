From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sun, 11 Oct 2026 17:09:16 +0000
Message-ID: <554503.rc4242448002@nixpkgs.nixlore.dev>
In-Reply-To: <554503.patch.504a37201a40@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev> <554503.patch.504a37201a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#discussion_r4242448002
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helion/package.nix b/pkgs/by-name/he/helion/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  selfContainedBuild = true;
> +  dotnetFlags = [
> +    "-p:AOT=true"
> +    "-p:SourceRevisionId=${finalAttrs.version}"
> +  ];
> +
> +  patches = [
> +    # Fix crash when the working directory is /, as in a darwin app bundle

```suggestion
    # Fix crash when the working directory is /, as in a darwin app bundle
    # https://github.com/Helion-Engine/Helion/pull/1840
```
