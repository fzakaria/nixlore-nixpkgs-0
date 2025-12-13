From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 17:12:53 +0000
Message-ID: <449089.rc2616420987@nixpkgs.nixlore.dev>
In-Reply-To: <449089.rc2616372227@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.rc2616372227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616420987
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sasdata/default.nix b/pkgs/development/python-modules/sasdata/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  dependencies = [ columnize ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # need network
> +  disabledTestPaths = [

It should be ok: https://github.com/NixOS/nixpkgs/blob/1eb50db428f9cdc2cd6ce68ed9174a46fd248faf/doc/languages-frameworks/python.section.md?plain=1#L1332
