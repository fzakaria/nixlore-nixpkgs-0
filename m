From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-pre-push: init at 0.2.1
Date: Tue, 23 Sep 2025 12:51:54 +0000
Message-ID: <445471.rc2372225827@nixpkgs.nixlore.dev>
In-Reply-To: <445471.patch.54d5e924a327@nixpkgs.nixlore.dev>
References: <445471@nixpkgs.nixlore.dev> <445471.patch.54d5e924a327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445471#discussion_r2372225827
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "jj-pre-push";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "acarapetis";
> +    repo = "jj-pre-push";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
