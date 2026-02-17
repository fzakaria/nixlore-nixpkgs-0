From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Tue, 17 Feb 2026 00:04:52 +0000
Message-ID: <436279.rc2814431596@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.0d0230faad1c@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.0d0230faad1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2814431596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "objection"
> +  ];
> +
> +  doCheck = false;
> +
> +  pythonRuntimeDepsCheck = false;

Why is the import disabled?
