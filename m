From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ib-async: init at 2.1.0, aeventkit: init at 2.1.0
Date: Thu, 27 Aug 2026 13:13:37 +0000
Message-ID: <554478.rc3872027543@nixpkgs.nixlore.dev>
In-Reply-To: <554478.patch.7dfd6f925c99@nixpkgs.nixlore.dev>
References: <554478@nixpkgs.nixlore.dev> <554478.patch.7dfd6f925c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554478#discussion_r3872027543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeventkit/default.nix b/pkgs/development/python-modules/aeventkit/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-0u7yeW2C27XqMPakcKZdXwg/F50vyLb6LX/JDLOkqHg=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +  dependencies = [
> +    numpy
> +  ];
> +

```suggestion

  nativeCheckInputs = [ pytestCheckHook ];

```
