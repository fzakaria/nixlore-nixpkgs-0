From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: init at 0.175.0
Date: Tue, 02 Sep 2025 10:11:36 +0000
Message-ID: <439443.rc2315613992@nixpkgs.nixlore.dev>
In-Reply-To: <439443.patch.20f113f1b194@nixpkgs.nixlore.dev>
References: <439443@nixpkgs.nixlore.dev> <439443.patch.20f113f1b194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439443#discussion_r2315613992
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    "tests/telemetry/test_telemetry.py"
> +  ];
> +
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +    pytestCheckHook
> +    qdrant-client
> +    versionCheckHook

Nit: sort.
