From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talculate: init at 0.2.0
Date: Sat, 26 Jul 2025 05:49:27 +0000
Message-ID: <428421.rc2232588213@nixpkgs.nixlore.dev>
In-Reply-To: <428421.patch.797e118a69d2@nixpkgs.nixlore.dev>
References: <428421@nixpkgs.nixlore.dev> <428421.patch.797e118a69d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428421#discussion_r2232588213
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talculate/package.nix b/pkgs/by-name/ta/talculate/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    };
> +    doCheck = false;
> +  });
> +in
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "talculate";
> +  version = "unstable-2025-07-25";

```suggestion
  version = "0-unstable-2025-07-25";
```
Versions must start with a digit, and, if there's no tagging or versioning whatsoever, the format is `0-unstable-DATE`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
