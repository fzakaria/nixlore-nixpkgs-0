From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Wed, 10 Jun 2026 13:53:32 +0000
Message-ID: <508042.rc3388872913@nixpkgs.nixlore.dev>
In-Reply-To: <508042.rc3380371690@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.rc3380371690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3388872913
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modelio/package.nix b/pkgs/by-name/mo/modelio/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.modelio.org/";
> +    changelog = "https://github.com/ModelioOpenSource/Modelio/releases/tag/v${finalAttrs.version}";
> +    description = "Open-source UML, BPMN, ArchiMate and SysML modeling environment";
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    license = lib.licenses.agpl3Only;

I added the comment:

https://github.com/gamebeaker/nixpkgs/blob/56e1b6425ae2550462fa3181d46d3aef745f51c3/pkgs/by-name/mo/modelio/package.nix#L32-L39
