From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Tue, 20 Oct 2026 17:43:05 +0000
Message-ID: <431137.rc4328236389@nixpkgs.nixlore.dev>
In-Reply-To: <431137.patch.cfdc0b60f10c@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev> <431137.patch.cfdc0b60f10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#discussion_r4328236389
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/core/package.nix b/pkgs/by-name/co/core/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    longDescription = ''
> +      Core is a modern programming language that uses a minimal set of
> +      orthogonal building blocks to ensure simplicity, readability,
> +      modifiability and stability.
> +    '';
> +    homepage = "https://core-lang.dev";
> +    changelog = "https://core-lang.dev/changes.html";
> +    license = lib.licenses.mit;

They use EUPL and MIT
https://codeberg.org/core-lang/core/src/branch/main/LICENSE
https://codeberg.org/core-lang/core/src/branch/main#license

MIT is only for the previous project it is based on ~what it seems a dependency? or a core lib? idk what DORA is...do you have more context?~
https://codeberg.org/core-lang/core/src/branch/main/LICENSE-DORA
