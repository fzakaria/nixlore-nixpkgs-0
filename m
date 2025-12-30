From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boinor: init at 0.19.0-unstable-2025-12-27
Date: Tue, 30 Dec 2025 23:53:13 +0000
Message-ID: <474693.rc2654325711@nixpkgs.nixlore.dev>
In-Reply-To: <474693.patch.00b68f5dc4cc@nixpkgs.nixlore.dev>
References: <474693@nixpkgs.nixlore.dev> <474693.patch.00b68f5dc4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474693#discussion_r2654325711
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boinor/default.nix b/pkgs/development/python-modules/boinor/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # so currently only 3.12 until fixed
> +  disabled = pythonOlder "3.11" || pythonAtLeast "3.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "boinor";
> +    repo = "boinor";
> +    rev = rev;
> +    sha256 = "sha256-FqoT0Zuff5MNiIYDwMRqULZqs31Mq57ZJCI9uzmEypM=";

```suggestion
    hash = "sha256-FqoT0Zuff5MNiIYDwMRqULZqs31Mq57ZJCI9uzmEypM=";
```
