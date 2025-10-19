From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtcreator: added function to compose package with plugins
Date: Sun, 19 Oct 2025 16:59:53 +0000
Message-ID: <438322.rc2443398209@nixpkgs.nixlore.dev>
In-Reply-To: <438322.patch.958ff5d36ebd@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev> <438322.patch.958ff5d36ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322#discussion_r2443398209
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qodeassist-plugin/default.nix b/pkgs/development/libraries/qodeassist-plugin/default.nix
> @@ -14,54 +15,64 @@
> [...]
> +        leveraging large language models through local providers like Ollama.
> +        Enhance your coding productivity with context-aware AI assistance directly
> +        in your Qt development environment.
> +      '';
> +      homepage = "https://github.com/Palm1r/QodeAssist";
> +      license = lib.licenses.gpl3Only;
> +      maintainers = [ lib.maintainers.zatm8 ];
> +      platforms = lib.platforms.linux;

Is it really specific to Linux?
