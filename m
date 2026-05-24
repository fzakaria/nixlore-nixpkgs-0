From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sun, 24 May 2026 09:40:00 +0000
Message-ID: <523246.rc3294212404@nixpkgs.nixlore.dev>
In-Reply-To: <523246.patch.f123c32d53be@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.patch.f123c32d53be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3294212404
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  src = fetchzip {
> +    inherit (source) url hash;
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ versionCheckHook ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];

versionCheckHook should not be added here, please read the documentation or check other examples in nixpkgs.
