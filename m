From: "LilDojd" <LilDojd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Tue, 10 Nov 2026 21:01:41 +0000
Message-ID: <550828.rc4530479062@nixpkgs.nixlore.dev>
In-Reply-To: <550828.rc4498586562@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.rc4498586562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r4530479062
X-GitHub-Login: LilDojd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ lildojd ];
> +    mainProgram = "glci";
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "x86_64-linux"

for `buildGoModule` the default is `go.meta.platforms`, which is larger? Not sure, will drop it per your call
