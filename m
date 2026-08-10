From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedparser-sgmllib: init at 2.1.0
Date: Mon, 10 Aug 2026 21:53:30 +0000
Message-ID: <551220.rc3753679069@nixpkgs.nixlore.dev>
In-Reply-To: <551220.patch.98a5088236f6@nixpkgs.nixlore.dev>
References: <551220@nixpkgs.nixlore.dev> <551220.patch.98a5088236f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551220#discussion_r3753679069
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser-sgmllib/default.nix b/pkgs/development/python-modules/feedparser-sgmllib/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "feedparser_sgmllib";
> +  version = "2.1.0";
> +  pyproject = true;
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-YfrPKRjEOJtbAHFPdsXgNDH/zZTNH1HWV+3WzXw5ZXk=";
> +  };
> +  build-system = [ setuptools ];

```suggestion
  build-system = [ poetry-core ];
```

https://github.com/python-syndication/feedparser-sgmllib/blob/648c6bc352c55170ef3fbd7340a698be7efbbb06/pyproject.toml#L17-L19
