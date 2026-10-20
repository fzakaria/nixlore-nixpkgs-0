From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Tue, 20 Oct 2026 21:19:41 +0000
Message-ID: <431137.rc4330439462@nixpkgs.nixlore.dev>
In-Reply-To: <431137.patch.cfdc0b60f10c@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev> <431137.patch.cfdc0b60f10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#discussion_r4330439462
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/core/package.nix b/pkgs/by-name/co/core/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    changelog = "https://core-lang.dev/changes.html";
> +    license = with lib.licenses; [
> +      eupl12
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "core";
> +    # The arm64 backend and the macOS support do not compile

> The source repository of the Core Programming Language implementation. Works on Linux, Windows and macOS (x86_64 and aarch64).

the repo readme says it does, have you dig into it / tried to fix it?
