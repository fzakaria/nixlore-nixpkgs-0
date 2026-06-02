From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 15:11:25 +0000
Message-ID: <527095.rc3342295336@nixpkgs.nixlore.dev>
In-Reply-To: <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3342295336
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    owner = "fzyzcjy";
> +    repo = "torch_memory_saver";
> +    # branch 0.0.9.post1
> +    rev = "0c88c358824bd304daeec34ac792a55e3fa2c1f2";
> +    hash = "sha256-xYkHhfCj3cOzAK5pmWCDfRw5FL8BzBkeUaDnqVlmSiY=";
> +  };
> +
> +  postPatch = ''

```suggestion
  # <comment explaining why we need to patch this (+ error message)>
  postPatch = ''
```
Last nit and we should be good to go.
