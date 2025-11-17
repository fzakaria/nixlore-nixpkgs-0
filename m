From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Mon, 17 Nov 2025 14:51:35 +0000
Message-ID: <459868.rc2534398298@nixpkgs.nixlore.dev>
In-Reply-To: <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.patch.f26157ad48fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2534398298
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  '';
> +
> +  meta = {
> +    mainProgram = "baballonia";
> +    platforms = lib.platforms.linux;
> +    homepage = "https://github.com/Project-Babble/Baballonia";
> +    description = "Free and open source eye and face tracking for social VR";
> +    license = lib.licenses.babble1;

Is this license likely to be used for other packages as well? If not, it probably doesn't need a licenses.nix entry and can just be inlined.
