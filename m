From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.agentic-thread-hunting-framework: 0.2.2 -> 0.4.0
Date: Wed, 21 Jan 2026 23:16:22 +0000
Message-ID: <482432.rc2714680520@nixpkgs.nixlore.dev>
In-Reply-To: <482432.patch.c952ced000e8@nixpkgs.nixlore.dev>
References: <482432@nixpkgs.nixlore.dev> <482432.patch.c952ced000e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482432#discussion_r2714680520
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agentic-threat-hunting-framework/default.nix b/pkgs/development/python-modules/agentic-threat-hunting-framework/default.nix
> @@ -5,30 +5,33 @@
> [...]
>    jinja2,
> +  python-dotenv,
>    pyyaml,
>    rich,
>    pytest-cov-stub,
>    pytestCheckHook,
>    scikit-learn,
> +  requests

```suggestion
  requests,
```
