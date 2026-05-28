From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: 3.192.0 -> 3.234.0
Date: Thu, 28 May 2026 12:30:41 +0000
Message-ID: <516851.rc3317758004@nixpkgs.nixlore.dev>
In-Reply-To: <516851.patch.3d48af9ac9cb@nixpkgs.nixlore.dev>
References: <516851@nixpkgs.nixlore.dev> <516851.patch.3d48af9ac9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516851#discussion_r3317758004
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix

Since `doCheck = false;`, the other check-related attributes should be removed.
