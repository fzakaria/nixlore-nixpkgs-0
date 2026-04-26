From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant-matter-hub: init
Date: Sun, 26 Apr 2026 16:46:50 +0000
Message-ID: <513732.rc3143808647@nixpkgs.nixlore.dev>
In-Reply-To: <513732.patch.b89e74847737@nixpkgs.nixlore.dev>
References: <513732@nixpkgs.nixlore.dev> <513732.patch.b89e74847737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513732#discussion_r3143808647
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Publish your home-assistant instance using Matter";
> +    homepage = "https://riddix.github.io/home-assistant-matter-hub/";
> +    changelog = "https://github.com/RiDDiX/home-assistant-matter-hub/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ kranzes ];

feel free to add me as a maintainer :)
