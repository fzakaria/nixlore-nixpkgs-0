From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Mon, 16 Nov 2026 12:07:46 +0000
Message-ID: <586824.rc4585507326@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4585365855@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4585365855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4585507326
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -40,65 +44,78 @@
> [...]
> +  pytest-xvfb,
>    pytestCheckHook,
> +  pyyaml,
> +  versionCheckHook,
> +  websockets,
> +
> +  fullTestSuite ? false,
> +  datalab-platform, # self

`finalAttrs.finalPackage.override` Doesn't work.
