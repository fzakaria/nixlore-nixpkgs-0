From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshm: init at 1.8.0
Date: Wed, 08 Oct 2025 17:18:44 +0000
Message-ID: <449990.rc2414535681@nixpkgs.nixlore.dev>
In-Reply-To: <449990.patch.799404675215@nixpkgs.nixlore.dev>
References: <449990@nixpkgs.nixlore.dev> <449990.patch.799404675215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449990#discussion_r2414535681
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "sshm";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Gu1llaum-3";
> +    repo = "sshm";
> +    rev = "049998c2355108ebaf2dce8e0a56e8e82e86432a";
> +    sha256 = "sha256-MD02BMWPmkJNFcXa+KCAupTAQtuaxOXgvKfvhbGZ4kc=";

```suggestion
    hash = "sha256-MD02BMWPmkJNFcXa+KCAupTAQtuaxOXgvKfvhbGZ4kc=";
```
