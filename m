From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Wed, 14 Jan 2026 23:05:00 +0000
Message-ID: <473776.rc2692381118@nixpkgs.nixlore.dev>
In-Reply-To: <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2692381118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    repo = "audiosource";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SlX8gjs7X5jfoeU6pyk4n8f6oMJgneGVt0pmFs48+mQ=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  patches = [ ./audiosource.patch ];

```suggestion
  patches = [
    # Comment explaining what this patch does and/or why we need it
    ./a-better-name-for-this-patch.patch
  ];
```
