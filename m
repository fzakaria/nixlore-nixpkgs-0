From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance-agent: init at 0.1.0
Date: Wed, 30 Sep 2026 08:36:42 +0000
Message-ID: <568524.rc4142561293@nixpkgs.nixlore.dev>
In-Reply-To: <568524.patch.c1008018a988@nixpkgs.nixlore.dev>
References: <568524@nixpkgs.nixlore.dev> <568524.patch.c1008018a988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568524#discussion_r4142561293
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glance-agent/package.nix b/pkgs/by-name/gl/glance-agent/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "-X github.com/glanceapp/agent/internal/agent.buildVersion=0-unstable-2025-10-03"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/glanceapp/agent";
> +    description = "Lightweight service that exposes system metrics via an HTTP API";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.all;

nit: You could leave this field out to inherit Go's platforms, which is probably slightly more accurate.
