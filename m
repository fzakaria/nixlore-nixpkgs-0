From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-openwakeword: 1.10.0 -> 2.0.0
Date: Sun, 19 Oct 2025 16:56:22 +0000
Message-ID: <452714.rc2443396864@nixpkgs.nixlore.dev>
In-Reply-To: <452714.rc2440702834@nixpkgs.nixlore.dev>
References: <452714@nixpkgs.nixlore.dev> <452714.rc2440702834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452714#discussion_r2443396864
X-GitHub-Login: mschwaig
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

I'm helping a colleague with updating `tflite` currently, but it's incredibly tedious to get working.
