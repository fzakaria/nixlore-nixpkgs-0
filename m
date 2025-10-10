From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] changedetection-io: 0.49.4 -> 0.50.14
Date: Fri, 10 Oct 2025 16:56:00 +0000
Message-ID: <445661.rc2421241731@nixpkgs.nixlore.dev>
In-Reply-To: <445661.patch.682d91c1cf0a@nixpkgs.nixlore.dev>
References: <445661@nixpkgs.nixlore.dev> <445661.patch.682d91c1cf0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445661#discussion_r2421241731
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyppeteer-ng/default.nix b/pkgs/development/python-modules/pyppeteer-ng/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +  version = "2.0.0rc10";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "dgtlmoon";
> +    repo = pname;

```suggestion
    repo = "pyppeteer-ng";
```
