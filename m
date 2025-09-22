From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Mon, 22 Sep 2025 00:53:45 +0000
Message-ID: <445085.rc2366480068@nixpkgs.nixlore.dev>
In-Reply-To: <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366480068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      --add-flags "-jar $out/share/java/JetUML-${finalAttrs.version}.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.jetuml.org/";
> +    description = "Desktop application for fast UML diagramming.";

```suggestion
    description = "Desktop application for fast UML diagramming";
```
