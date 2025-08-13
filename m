From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.osrf-pycommon: init at 2.1.7
Date: Wed, 13 Aug 2025 11:26:43 +0000
Message-ID: <432464.rc2273067577@nixpkgs.nixlore.dev>
In-Reply-To: <432464.patch.55a5425fc4f9@nixpkgs.nixlore.dev>
References: <432464@nixpkgs.nixlore.dev> <432464.patch.55a5425fc4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432464#discussion_r2273067577
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osrf-pycommon/default.nix b/pkgs/development/python-modules/osrf-pycommon/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "osrf_pycommon";
> +    tag = version;
> +    hash = "sha256-gKYeCvcJDJkW2OYP7K3eyztuPSkzE8dHoTUh4sKvxcM=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ importlib-metadata ];

```suggestion
```

Only needed for older Python releases, https://github.com/osrf/osrf_pycommon/blob/2.1.7/setup.py#L5C1-L7C2
