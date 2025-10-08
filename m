From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Wed, 08 Oct 2025 08:40:46 +0000
Message-ID: <431371.rc2413068447@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2413068447
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/update.sh b/pkgs/by-name/di/dingtalk/update.sh
> @@ -0,0 +1,82 @@
> [...]
> +# Darwin aarch64 (Apple Silicon)
> +DARWIN_AARCH64_URL="https://www.dingtalk.com/mac/d/qd=mac-arm64"
> +DARWIN_AARCH64_ACTUAL_URL=$(curl -sI "$DARWIN_AARCH64_URL" | grep -i location | head -1 | sed 's/location: //i' | tr -d '\r')
> +DARWIN_AARCH64_HASH=$(nix-prefetch-url "$DARWIN_AARCH64_ACTUAL_URL")
> +
> +# Darwin x86_64 (Intel)
> +DARWIN_X86_64_URL="https://www.dingtalk.com/mac/d/"
> +DARWIN_X86_64_ACTUAL_URL=$(curl -sI "$DARWIN_X86_64_URL" | grep -i location | head -1 | sed 's/location: //i' | tr -d '\r')

Same as above.
