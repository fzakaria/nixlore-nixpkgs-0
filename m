From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-openwakeword: 1.10.0 -> 2.0.0
Date: Fri, 17 Oct 2025 17:36:19 +0000
Message-ID: <452714.rc2440702834@nixpkgs.nixlore.dev>
In-Reply-To: <452714.patch.e48e6e0d6af4@nixpkgs.nixlore.dev>
References: <452714@nixpkgs.nixlore.dev> <452714.patch.e48e6e0d6af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452714#discussion_r2440702834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Alternative Python library for openWakeWord";
> +    homepage = "https://github.com/rhasspy/pyopen-wakeword/tree/main";
> +    changelog = "https://github.com/rhasspy/pyopen-wakeword/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ hexa ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

We can't build libtensorflowlite from source?
