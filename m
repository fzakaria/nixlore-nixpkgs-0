From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Fri, 06 Nov 2026 23:10:21 +0000
Message-ID: <550828.rc4498586562@nixpkgs.nixlore.dev>
In-Reply-To: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r4498586562
X-GitHub-Login: faukah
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

Why this? x86_64-darwin support has been dropped from nixpkgs.
