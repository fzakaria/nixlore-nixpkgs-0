From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plezy: init at 1.14.1
Date: Sun, 18 Jan 2026 10:28:31 +0000
Message-ID: <480884.rc2702291198@nixpkgs.nixlore.dev>
In-Reply-To: <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
References: <480884@nixpkgs.nixlore.dev> <480884.patch.77a1e2962e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480884#discussion_r2702291198
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    homepage = "https://github.com/edde746/plezy";
> +    mainProgram = "plezy";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ mio ];
> +    platforms = lib.platforms.linux;
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryNativeCode # bundles prebuilt WebRTC artifacts

move to libwebrtc = fetchzip {...
