From: "jobs62" <jobs62@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octl: init at 0.0.31
Date: Mon, 02 Nov 2026 13:23:12 +0000
Message-ID: <560795.rc4442882728@nixpkgs.nixlore.dev>
In-Reply-To: <560795.rc4410432759@nixpkgs.nixlore.dev>
References: <560795@nixpkgs.nixlore.dev> <560795.rc4410432759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560795#discussion_r4442882728
X-GitHub-Login: jobs62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octl/package.nix b/pkgs/by-name/oc/octl/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  # Tests requires either network connection, OUTSCALE credentials, or writable home directory.
> +  doCheck = false;

I did an in-depth inventory, and 31 out of 46 tests are not suited to run in the sandbox. would you allow me to have a enable list instead of a disable list ?
