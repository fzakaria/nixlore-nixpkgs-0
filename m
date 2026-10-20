From: "ytausch" <ytausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffle: init at 0.5.5
Date: Tue, 20 Oct 2026 12:39:55 +0000
Message-ID: <563908.rc4325014666@nixpkgs.nixlore.dev>
In-Reply-To: <563908.rc4319491243@nixpkgs.nixlore.dev>
References: <563908@nixpkgs.nixlore.dev> <563908.rc4319491243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563908#discussion_r4325014666
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffle/package.nix b/pkgs/by-name/di/diffle/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  withWebLanguageServers ? false,
> +  withRustLanguageServer ? false,
> +  withPythonLanguageServer ? false,
> +  withCSharpLanguageServer ? false,
> +
> +  # Extra language servers or other tools to make available to `diffle` on
> +  # `PATH`, e.g. `diffle.override { extraRuntimePackages = [ gopls ]; }`.
> +  extraRuntimePackages ? [ ],

Good point, I dropped them along with `extraRuntimePackages`. Instead, I kept a small `withRuntimePackages` passthrough.
