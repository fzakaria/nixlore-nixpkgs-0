From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Wed, 21 Jan 2026 16:23:32 +0000
Message-ID: <466747.rc2713339211@nixpkgs.nixlore.dev>
In-Reply-To: <466747.r3688163700@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.r3688163700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2713339211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbit_manage/bencodepy.patch b/pkgs/by-name/qb/qbit_manage/bencodepy.patch
> @@ -0,0 +1,14 @@
> [...]
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -18,7 +18,7 @@ authors = [
> + ]
> + dependencies = [
> +     "argon2-cffi==25.1.0",
> +-    "bencodepy==0.9.5",
> ++    "bencode.py==4.0.0",

Please use substituteInPlace to make updating the package easier. Also I think we should convert all == first to >= and then rename bencodepy.
