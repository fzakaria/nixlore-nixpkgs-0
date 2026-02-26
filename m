From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Thu, 26 Feb 2026 13:14:51 +0000
Message-ID: <493887.rc2858973242@nixpkgs.nixlore.dev>
In-Reply-To: <493887.rc2852202625@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev> <493887.rc2852202625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#discussion_r2858973242
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
> @@ -25,18 +25,33 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +      onnx-asr
> +    ]
> +    ++ onnx-asr.optional-dependencies.cpu
> +    ++ onnx-asr.optional-dependencies.hub;
> +    zeroconf = [
> +      wyoming
> +    ]
> +    ++ wyoming.optional-dependencies.zeroconf;

Sorry, I realized I should have kept it for documentation purposes.
But while we are at it, it seems like I accidentally found a very bad behavior of github comments that I wasn't aware of.
When the comment is deleted the ownership of it shifts to the one who answered making it seem like they initiated the comment and in this case it misrepresents what they meant.
I suggest you resolve this (I can't) or delete your comment too.

_if a reviewer is reading this thread - ignore it, R38 to R54 is fine_
