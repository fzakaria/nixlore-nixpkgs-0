From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leetcode-tui: init at 0.5.2
Date: Wed, 08 Oct 2025 20:40:56 +0000
Message-ID: <449988.rc2414987603@nixpkgs.nixlore.dev>
In-Reply-To: <449988.patch.4bdb61159b0c@nixpkgs.nixlore.dev>
References: <449988@nixpkgs.nixlore.dev> <449988.patch.4bdb61159b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449988#discussion_r2414987603
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leetcode-tui/package.nix b/pkgs/by-name/le/leetcode-tui/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  cargoHash = "sha256-JJMsJxadEHgo7Xk57zsjchEYZPUL31eJ3BmDA/f4rxI=";
> +
> +  OPENSSL_NO_VENDOR = 1;
> +  cargoBuildFlags = [
> +    "-p"
> +    "leetcode-tui-rs"
> +  ];
> +

```suggestion
strictDeps = true;
```
