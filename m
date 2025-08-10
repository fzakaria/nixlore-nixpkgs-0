From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Sun, 10 Aug 2025 18:51:01 +0000
Message-ID: <432579.rc2265398695@nixpkgs.nixlore.dev>
In-Reply-To: <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev> <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#discussion_r2265398695
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "sasl-xoauth2";
> +  version = "0.25";
> +
> +  src = fetchFromGitHub {
> +    owner = "tarickb";
> +    repo = "sasl-xoauth2";
> +    rev = "release-${version}";
> +    sha256 = "sha256-UYxVhKMH7JyGJ49rgEWptFsz8fGbA4DGjZeLgKnCXT4=";

```suggestion
    hash = "sha256-UYxVhKMH7JyGJ49rgEWptFsz8fGbA4DGjZeLgKnCXT4=";
```
