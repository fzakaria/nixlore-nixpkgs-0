From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] licomp-toolkit: init at 0.5.20
Date: Tue, 09 Jun 2026 15:33:27 +0000
Message-ID: <529429.rc3381905491@nixpkgs.nixlore.dev>
In-Reply-To: <529429.rc3371814403@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev> <529429.rc3371814403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429#discussion_r3381905491
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foss-flame/default.nix b/pkgs/development/python-modules/foss-flame/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  dependencies = [
> +    jsonschema
> +    license-expression
> +    osadl-matrix
> +    pyyaml
> +    spdx-license-list
> +  ];
> +

Even with the tests I think adding pythonImportsCheck is good too
