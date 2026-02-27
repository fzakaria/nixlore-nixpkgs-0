From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Fri, 27 Feb 2026 17:17:48 +0000
Message-ID: <493887.rc2865369480@nixpkgs.nixlore.dev>
In-Reply-To: <493887.rc2852202625@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev> <493887.rc2852202625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#discussion_r2865369480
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

While making a thread about the zeroconf default I mentioned too much code the first time.
I tried to resolve it before deleting to avoid the same situation as with this thread, but got `Failed to resolve thread` anyway.
Then I deleted the comment because I can't resolve it and the thread was gone.
Following that logic if all comments in this thread are deleted it will most likely be gone too.
