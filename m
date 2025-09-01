From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.streamlit-jupyter: init at 0.3.1
Date: Mon, 01 Sep 2025 06:50:29 +0000
Message-ID: <438959.rc2313040366@nixpkgs.nixlore.dev>
In-Reply-To: <438959.patch.933032acb476@nixpkgs.nixlore.dev>
References: <438959@nixpkgs.nixlore.dev> <438959.patch.933032acb476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438959#discussion_r2313040366
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stqdm/default.nix b/pkgs/development/python-modules/stqdm/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  dependencies = [
> +    tqdm
> +    streamlit
> +  ];
> +

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
  
```

We should run tests where possible. Other than that, LGTM!
