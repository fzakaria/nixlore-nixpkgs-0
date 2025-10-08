From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Wed, 08 Oct 2025 08:44:46 +0000
Message-ID: <449689.rc2413082007@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#discussion_r2413082007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch b/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch

Thanks. Is there a reason you did not use `fetchpatch` (with `includes` parameter)?
