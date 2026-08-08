From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: init at 2.6.0
Date: Sat, 08 Aug 2026 15:37:59 +0000
Message-ID: <547597.rc3740980120@nixpkgs.nixlore.dev>
In-Reply-To: <547597.patch.9738548d822f@nixpkgs.nixlore.dev>
References: <547597@nixpkgs.nixlore.dev> <547597.patch.9738548d822f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547597#discussion_r3740980120
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "claration";
> +    repo = "Impactor";
> +    rev = "v2.6.0";
> +    sha256 = "sha256-ahKJ3NRZvyLhhEYtH0fB2s7yF3HsD3WrTaA1O1knFsg=";
> +  };
> +
> +  cargoLock = {

Can `cargoHash` be used here instead? It would avoid having to update the entire lockfile manually in the future.
