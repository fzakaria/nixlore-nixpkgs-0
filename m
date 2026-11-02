From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Mon, 02 Nov 2026 19:18:14 +0000
Message-ID: <570031.rc4446679871@nixpkgs.nixlore.dev>
In-Reply-To: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4446679871
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Serial port programming in C++";
> +    homepage = "https://github.com/crayzeewulf/libserial";
> +    changelog = "https://github.com/crayzeewulf/libserial/releases/tag/v${finalAttrs.version}";

`changelog = "https://github.com/crayzeewulf/libserial/releases/tag/${finalAttrs.src.tag}";`
