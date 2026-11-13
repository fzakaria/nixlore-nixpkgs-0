From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-system-metrics: disable broken tests
Date: Fri, 13 Nov 2026 12:52:10 +0000
Message-ID: <587444.rc4563476544@nixpkgs.nixlore.dev>
In-Reply-To: <587444.patch.2baf83500fec@nixpkgs.nixlore.dev>
References: <587444@nixpkgs.nixlore.dev> <587444.patch.2baf83500fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587444#discussion_r4563476544
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
> @@ -29,6 +30,19 @@ buildPythonPackage {
>      pytestCheckHook
>    ];
>  
> +  pytestFlags = [
> +    "-vv"
> +    "-x"
> +  ];
> +

```suggestion
```

I assume this was to help you debug.
