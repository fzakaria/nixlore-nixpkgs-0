From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: pin pnpm to v10
Date: Mon, 08 Jun 2026 11:58:48 +0000
Message-ID: <529495.rc3372993126@nixpkgs.nixlore.dev>
In-Reply-To: <529495.patch.e91e36f9f2e6@nixpkgs.nixlore.dev>
References: <529495@nixpkgs.nixlore.dev> <529495.patch.e91e36f9f2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529495#discussion_r3372993126
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/remove-duplicate-versions-of-sys-metrics.patch b/pkgs/by-name/rq/rquickshare/remove-duplicate-versions-of-sys-metrics.patch

This patch used to be needed because of a bug in `fetchCargoVendor`, but it is fixed now
