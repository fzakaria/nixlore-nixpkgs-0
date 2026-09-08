From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Tue, 08 Sep 2026 13:50:39 +0000
Message-ID: <547702.rc3958594562@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.bc54ed63ae31@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.bc54ed63ae31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3958594562
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -178,37 +221,56 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
>        syrupy
>      ];
>    };
>  
>    nativeCheckInputs =
>      with pythonPackages;
>      [
> +      ffmpeg_7-headless

```suggestion
```
