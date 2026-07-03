From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iredis: 1.15.2 -> 1.16.1
Date: Fri, 03 Jul 2026 19:21:32 +0000
Message-ID: <537349.rc3521574162@nixpkgs.nixlore.dev>
In-Reply-To: <537349.rc3521432127@nixpkgs.nixlore.dev>
References: <537349@nixpkgs.nixlore.dev> <537349.rc3521432127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537349#discussion_r3521574162
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
> @@ -37,10 +32,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      pygments
>      python-dateutil
>      redis
> -    wcwidth
>    ];

`strictDeps` is already set by default for `python3Packages.buildPythonApplication`. `__structuredAttrs` is set now.
