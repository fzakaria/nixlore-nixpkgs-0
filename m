From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyunpan: init at 0.3.7
Date: Wed, 28 Jan 2026 02:20:56 +0000
Message-ID: <483949.rc2734573746@nixpkgs.nixlore.dev>
In-Reply-To: <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
References: <483949@nixpkgs.nixlore.dev> <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483949#discussion_r2734573746
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyunpan/package.nix b/pkgs/by-name/al/aliyunpan/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  # skip test
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "tickstep";
> +    repo = "aliyunpan";
> +    rev = "v${version}";

Use `tag` instead of `rev`.

```suggestion
    tag = "v${finalAttrs.version}";
```
