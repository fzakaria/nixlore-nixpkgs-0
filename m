From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 15:35:07 +0000
Message-ID: <449089.rc2616372227@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.8dec332cd96a@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.8dec332cd96a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616372227
X-GitHub-Login: SuperSandro2000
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

Those are for files only. disabledTests is for names but we do not have a combination for both of them.
