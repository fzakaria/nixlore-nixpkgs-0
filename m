From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataform: init at 3.0.63
Date: Mon, 03 Aug 2026 20:22:03 +0000
Message-ID: <548647.rc3707399608@nixpkgs.nixlore.dev>
In-Reply-To: <548647.rc3706975492@nixpkgs.nixlore.dev>
References: <548647@nixpkgs.nixlore.dev> <548647.rc3706975492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548647#discussion_r3707399608
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dataform/package.nix b/pkgs/by-name/da/dataform/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +      workflow = testers.runCommand {
> +        name = "${finalAttrs.pname}-workflow-test";
> +        nativeBuildInputs = [
> +          finalAttrs.finalPackage
> +          cacert
> +        ];
> +        script = ''
> +          export HOME="$(mktemp -d)"

Done 🚀 
Thanks for the review!
