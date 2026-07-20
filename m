From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-normalize: use pythonRelaxDeps
Date: Mon, 20 Jul 2026 04:07:22 +0000
Message-ID: <543693.rc3611974132@nixpkgs.nixlore.dev>
In-Reply-To: <543693.patch.6862236e6aeb@nixpkgs.nixlore.dev>
References: <543693@nixpkgs.nixlore.dev> <543693.patch.6862236e6aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543693#discussion_r3611974132
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpeg-normalize/package.nix b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
> @@ -27,12 +27,9 @@ python3Packages.buildPythonApplication rec {
>      ]
>      ++ [ ffmpeg ];

@luftmensch-luftmensch @prusnak This should use `makeWrapperArgs` instead or the path to the binary should be patched into the code.
