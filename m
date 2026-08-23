From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Sun, 23 Aug 2026 21:27:45 +0000
Message-ID: <501444.rc3839643239@nixpkgs.nixlore.dev>
In-Reply-To: <501444.rc3833426891@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.rc3833426891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3839643239
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pythonRelaxDeps = [ "colorlog" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    ffmpeg
> +  ];
> +
> +  # Tests require network access and specific ffmpeg features

agreed - left disabled.

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): drafted with Claude Code (claude-fable-5).
