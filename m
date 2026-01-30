From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Fri, 30 Jan 2026 18:19:51 +0000
Message-ID: <473776.rc2747446571@nixpkgs.nixlore.dev>
In-Reply-To: <473776.rc2692381118@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.rc2692381118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2747446571
X-GitHub-Login: ikcii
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

Does this one work? Not sure if I'm linking it correctly here but:
https://github.com/NixOS/nixpkgs/pull/473776/changes#diff-2374b0caf75a12792d7beadac118f65d14f3535579186568a63cb9e8e7beb20aR25
