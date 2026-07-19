From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: add aarch64-darwin support
Date: Sun, 19 Jul 2026 13:03:01 +0000
Message-ID: <543384.rc3610599395@nixpkgs.nixlore.dev>
In-Reply-To: <543384.patch.b8728694d575@nixpkgs.nixlore.dev>
References: <543384@nixpkgs.nixlore.dev> <543384.patch.b8728694d575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543384#discussion_r3610599395
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/darwin.nix b/pkgs/applications/editors/android-studio/darwin.nix
> @@ -0,0 +1,192 @@
> [...]
> +            else
> +              "https://developer.android.com/studio/preview/index.html";
> +          license = with lib.licenses; [
> +            asl20
> +            unfree
> +          ];
> +          platforms = [
> +            "x86_64-linux"

this file is dedicated to darwin, so we should remove this, right?
