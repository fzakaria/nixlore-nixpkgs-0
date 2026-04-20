From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macshot: init at 4.0.4
Date: Mon, 20 Apr 2026 11:41:31 +0000
Message-ID: <506894.rc3110338210@nixpkgs.nixlore.dev>
In-Reply-To: <506894.patch.1b27481c417a@nixpkgs.nixlore.dev>
References: <506894@nixpkgs.nixlore.dev> <506894.patch.1b27481c417a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506894#discussion_r3110338210
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macshot/package.nix b/pkgs/by-name/ma/macshot/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  dontBuild = true;
> +  dontFixup = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Feature-packed native macOS screenshot tool: annotate, auto-redact PII, record GIFs, OCR + translate, scroll capture, beautify, and more. No Electron, no subscription.";

would be nice if this was shorter, you can add more details to `meta.longDescription` :)
