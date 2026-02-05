From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Thu, 05 Feb 2026 15:38:23 +0000
Message-ID: <479590.rc2769813283@nixpkgs.nixlore.dev>
In-Reply-To: <479590.rc2769782810@nixpkgs.nixlore.dev>
References: <479590@nixpkgs.nixlore.dev> <479590.rc2769782810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590#discussion_r2769813283
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -21,31 +20,91 @@
> [...]
> +    outputHash =
> +      {
> +        aarch64-darwin = "sha256-YbjDAa2KG8U0ODqIYc5h7iNr5px+6+iforDrPomOVDo=
> +";
> +        aarch64-linux = "sha256-JoUPAfBF4xdQxtx+J/VNpYomBACNsL7Wes0XXuGByGk=
> +";
> +        x86_64-darwin = "sha256-YzxQyZPfcQci8QsGEDRTcc2A9tmvem3cHkv/OBFlWDQ=
> +";

Hah, good catch. Thanks. Fixed.
