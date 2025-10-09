From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Thu, 09 Oct 2025 07:05:28 +0000
Message-ID: <449689.rc2415767480@nixpkgs.nixlore.dev>
In-Reply-To: <449689.rc2413082007@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev> <449689.rc2413082007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#discussion_r2415767480
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch b/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch

If the upstream fix is incomplete, please mention it in the comment so that the patch is not just dropped on next bump.

Ideally, this fix should be upstreamed or at least reported as well (and also linked in the comment), so that we do not have to carry the patch forever.
