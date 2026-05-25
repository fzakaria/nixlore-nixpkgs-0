From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.opentelemetry-{api, instrumentation}: bump
Date: Mon, 25 May 2026 00:18:35 +0000
Message-ID: <498050.rc3295574546@nixpkgs.nixlore.dev>
In-Reply-To: <498050.rc3295557068@nixpkgs.nixlore.dev>
References: <498050@nixpkgs.nixlore.dev> <498050.rc3295557068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498050#discussion_r3295574546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
> @@ -34,6 +34,8 @@ buildPythonPackage {
>      pytestCheckHook
>    ];
>  
> +  doCheck = false;

there is a fix available upstream https://github.com/open-telemetry/opentelemetry-python-contrib/commit/69a94e0c3b25edfdc4abeb18a4d26f5b7532e7ba
