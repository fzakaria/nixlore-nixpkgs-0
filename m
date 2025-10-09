From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Thu, 09 Oct 2025 07:28:06 +0000
Message-ID: <449689.rc2415827969@nixpkgs.nixlore.dev>
In-Reply-To: <449689.rc2413082007@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev> <449689.rc2413082007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#discussion_r2415827969
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch b/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch

That is super weird. Meson performs function check and should only define the constant when it is present:

https://gitlab.gnome.org/GNOME/gtk/-/blob/b4151ee7abca049800a88d69b23396d47e652599/meson.build#L259
