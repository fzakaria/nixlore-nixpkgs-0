From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irsim: init at 9.7.119
Date: Wed, 27 Aug 2025 21:41:19 +0000
Message-ID: <437679.rc2305355233@nixpkgs.nixlore.dev>
In-Reply-To: <437679.patch.ef8e1526867e@nixpkgs.nixlore.dev>
References: <437679@nixpkgs.nixlore.dev> <437679.patch.ef8e1526867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437679#discussion_r2305355233
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irsim/package.nix b/pkgs/by-name/ir/irsim/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "irsim";
> +  version = "9.7.119";
> +
> +  src = fetchFromGitHub {
> +    owner = "RTimothyEdwards";
> +    repo = "irsim";
> +    tag = "${version}";
> +    sha256 = "sha256-XtmSxZfMknx13KXVo5pHPGIOUWU0x3AH608+6qVYqlQ=";

```suggestion
    hash = "sha256-XtmSxZfMknx13KXVo5pHPGIOUWU0x3AH608+6qVYqlQ=";
```
- #325892
