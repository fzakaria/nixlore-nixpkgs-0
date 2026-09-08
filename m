From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Tue, 08 Sep 2026 13:46:41 +0000
Message-ID: <547702.rc3958558044@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.bc54ed63ae31@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.bc54ed63ae31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3958558044
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -249,13 +324,16 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>    pythonImportsCheck = [ "music_assistant" ];
>  
>    passthru = {
> +    ffmpeg = ffmpeg_7-headless;

```suggestion
```
