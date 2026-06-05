From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.azure-mgmt-containerinstance: migrate to pyproject
Date: Fri, 05 Jun 2026 08:08:41 +0000
Message-ID: <528250.rc3361308132@nixpkgs.nixlore.dev>
In-Reply-To: <528250.patch.77c35b03c60e@nixpkgs.nixlore.dev>
References: <528250@nixpkgs.nixlore.dev> <528250.patch.77c35b03c60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528250#discussion_r3361308132
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix b/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix

Could you please fix the deps (https://github.com/Azure/azure-sdk-for-python/blob/main/sdk/containerinstance/azure-mgmt-containerinstance/pyproject.toml#L30-L33) too, while you are on it? Thanks
