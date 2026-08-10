From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedparser-sgmllib: init at 2.1.0
Date: Mon, 10 Aug 2026 18:57:01 +0000
Message-ID: <551220.rc3752479427@nixpkgs.nixlore.dev>
In-Reply-To: <551220.patch.98a5088236f6@nixpkgs.nixlore.dev>
References: <551220@nixpkgs.nixlore.dev> <551220.patch.98a5088236f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551220#discussion_r3752479427
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser-sgmllib/default.nix b/pkgs/development/python-modules/feedparser-sgmllib/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  disabledTests = [ ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ ];
> +
> +  meta = {
> +    homepage = "https://pypi.org/project/feedparser-sgmllib/";

```suggestion
    homepage = "https://pypi.org/project/feedparser-sgmllib/";
    changelog = "https://github.com/python-syndication/feedparser-sgmllib/releases/tag/v${version}";

```
