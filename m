From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zyouz: init at 0.2.0
Date: Tue, 24 Mar 2026 22:42:18 +0000
Message-ID: <500262.rc2984739581@nixpkgs.nixlore.dev>
In-Reply-To: <500262.patch.823dd68025de@nixpkgs.nixlore.dev>
References: <500262@nixpkgs.nixlore.dev> <500262.patch.823dd68025de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500262#discussion_r2984739581
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zy/zyouz/package.nix b/pkgs/by-name/zy/zyouz/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-m8KTillhvWqIAACKL9k8iYVLyp9iXu5pl/AaCFvfuu8=";
> +  };
> +
> +  nativeBuildInputs = [ zig ];
> +
> +  # Zig tests require a TTY, which is unavailable in the Nix sandbox
> +  dontUseZigCheck = true;
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

```
