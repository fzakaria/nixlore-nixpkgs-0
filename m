From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.streamlit-jupyter: init at 0.3.1
Date: Sun, 31 Aug 2025 19:46:33 +0000
Message-ID: <438959.rc2312603974@nixpkgs.nixlore.dev>
In-Reply-To: <438959.patch.933032acb476@nixpkgs.nixlore.dev>
References: <438959@nixpkgs.nixlore.dev> <438959.patch.933032acb476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438959#discussion_r2312603974
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stqdm/default.nix b/pkgs/development/python-modules/stqdm/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tqdm
> +    streamlit
> +  ];
> +
> +  pythonImportsCheck = [ "stqdm" ];
> +
> +  meta = {
> +    homepage = "https://github.com/Wirg/stqdm";

```suggestion
    homepage = "https://github.com/Wirg/stqdm";
    changelog = "https://github.com/Wirg/stqdm/releases/tag/${src.tag}";
```
