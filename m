From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macism: init at 3.0.10
Date: Mon, 08 Dec 2025 01:52:09 +0000
Message-ID: <468384.rc2596817340@nixpkgs.nixlore.dev>
In-Reply-To: <468384.rc2596772897@nixpkgs.nixlore.dev>
References: <468384@nixpkgs.nixlore.dev> <468384.rc2596772897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468384#discussion_r2596817340
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macism/package.nix b/pkgs/by-name/ma/macism/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-version-check";
> +      url = "https://github.com/laishulu/macism/commit/928f6f55e9cdaaf39ae5fe7ce7f803d608c68565.patch";
> +      hash = "sha256-30mOsEWzg91X7m2XTzpKjDgjmKE/fNZA9SYVtL3VF+U=";
> +    })
> +  ];

Got it, thanks!
