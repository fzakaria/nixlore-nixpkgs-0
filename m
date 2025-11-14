From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.4 -> 1.8.5
Date: Fri, 14 Nov 2025 11:14:34 +0000
Message-ID: <461477.r3464448031@nixpkgs.nixlore.dev>
In-Reply-To: <461477@nixpkgs.nixlore.dev>
References: <461477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461477#pullrequestreview-3464448031
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This can be merged. [Changelog](https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git/tag/?h=libtraceevent-1.8.5) looks OK. Unfortunately, the newly added plugin `plugin_net` is not available in our package, because it was not added to `meson.build`, which we use for building the package. A fix was [sent upstream](https://lore.kernel.org/linux-trace-devel/20251114111025.21303-1-michal.sojka@cvut.cz/T/#u). If somebody needs the plugin in nixpkgs build, we can add the patch in a later PR.

Reviewed-by: wentasah <wentasah@users.noreply.github.com>
