From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btp-cli: init at 2.116.2
Date: Tue, 25 Aug 2026 11:06:42 +0000
Message-ID: <556101.rc3852333166@nixpkgs.nixlore.dev>
In-Reply-To: <556101.patch.8c36fc40b8ea@nixpkgs.nixlore.dev>
References: <556101@nixpkgs.nixlore.dev> <556101.patch.8c36fc40b8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556101#discussion_r3852333166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btp-cli/update.py b/pkgs/by-name/bt/btp-cli/update.py
> @@ -0,0 +1,85 @@
> [...]
> +DARWIN_X64_DOWNLOAD_URL = f"{DOWNLOAD_BASE_URL}/btp-cli-darwin-amd64-{VERSION}.tar.gz"
> +LINUX_ARM64_DOWNLOAD_URL = f"{DOWNLOAD_BASE_URL}/btp-cli-linux-arm64-{VERSION}.tar.gz"
> +LINUX_X64_DOWNLOAD_URL = f"{DOWNLOAD_BASE_URL}/btp-cli-linux-amd64-{VERSION}.tar.gz"
> +
> +DARWIN_ARM64_SHA1_URL = f"{DARWIN_ARM64_DOWNLOAD_URL}.sha1"
> +DARWIN_X64_SHA1_URL = f"{DARWIN_X64_DOWNLOAD_URL}.sha1"
> +LINUX_ARM64_SHA1_URL = f"{LINUX_ARM64_DOWNLOAD_URL}.sha1"
> +LINUX_X64_SHA1_URL = f"{LINUX_X64_DOWNLOAD_URL}.sha1"

mäh, we normally use sha256
