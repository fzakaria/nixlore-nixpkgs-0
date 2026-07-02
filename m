From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civicrm init at 6.15.3
Date: Thu, 02 Jul 2026 01:13:23 +0000
Message-ID: <537513.rc3509874965@nixpkgs.nixlore.dev>
In-Reply-To: <537513.patch.c6a64e8e4562@nixpkgs.nixlore.dev>
References: <537513@nixpkgs.nixlore.dev> <537513.patch.c6a64e8e4562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537513#discussion_r3509874965
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "civicrm";
> +    repo = "civicrm-core";
> +    tag = finalAttrs.version;
> +    hash = "sha256-BKiV2dZSFo5asnTwtnNsJrZKjFd9Ar3a3kaIlpuGDp8=";
> +  };
> +
> +  __structuredAttrs = true;

nit: I've seen in a few places __structuredAttrs consistently right under version
