From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Tue, 10 Nov 2026 20:44:40 +0000
Message-ID: <550828.rc4530302693@nixpkgs.nixlore.dev>
In-Reply-To: <550828.rc4498586562@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.rc4498586562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r4530302693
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

I don't think we even need this list. the default platforms *are* the one you are listing.
