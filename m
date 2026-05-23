From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sat, 23 May 2026 10:09:57 +0000
Message-ID: <523246.rc3292568600@nixpkgs.nixlore.dev>
In-Reply-To: <523246.rc3292512044@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.rc3292512044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3292568600
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    maintainers = with maintainers; [ u3kkasha ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    mainProgram = "agy";

Done! Added `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];` to the meta block as per the [Nixpkgs manual guidelines](https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-meta-sourceProvenance) for pre-compiled binaries.
