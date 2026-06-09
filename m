From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Tue, 09 Jun 2026 16:05:11 +0000
Message-ID: <508042.rc3382111543@nixpkgs.nixlore.dev>
In-Reply-To: <508042.rc3380371690@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.rc3380371690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3382111543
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

They have a weird process to packaging as they describe here: https://github.com/ModelioOpenSource/Modelio/wiki/Build-Modelio-Index

tldr: They use the eclipse gui for packaging as a necessary build step. 

I tried building it via the cli but with the current maven version i am unable to build it.
