From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 1.0.0 -> 1.0.1
Date: Mon, 27 Apr 2026 15:52:58 +0000
Message-ID: <514021.c4328434977@nixpkgs.nixlore.dev>
In-Reply-To: <514021@nixpkgs.nixlore.dev>
References: <514021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514021#issuecomment-4328434977
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514021`
Commit: [`77a59faf3e10526fb0496f2b6faf384e970252fb`](https://github.com/NixOS/nixpkgs/commit/77a59faf3e10526fb0496f2b6faf384e970252fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77a59faf3e10526fb0496f2b6faf384e970252fb..pull/514021/head))
Merge: [`2133d03ca05b6ce90ae408d6b44317e8e31b99c5`](https://github.com/NixOS/nixpkgs/commit/2133d03ca05b6ce90ae408d6b44317e8e31b99c5)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25001939242

---
### `x86_64-linux`

  :white_check_mark: 35 packages built:

- boca
- brutespray
- crowbar
- crowbar.dist
- freac
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- librenms
- medusa
- medusa.man
- miktex
- monitoring-plugins
- nagiosPlugins.check_wmi_plus
- phosh
- phosh-mobile-settings
- remmina
- uriparser
- weston
- winboat
- x11docker
- xwayland-run
- xwayland-run.man

---
### `aarch64-linux`

  :white_check_mark: 30 packages built:

- brutespray
- crowbar
- crowbar.dist
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- librenms
- medusa
- medusa.man
- miktex
- monitoring-plugins
- phosh
- phosh-mobile-settings
- remmina
- uriparser
- weston
- x11docker
- xwayland-run
- xwayland-run.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- brutespray
- gtk-frdp

  :white_check_mark: 5 packages built:

- freerdp
- medusa
- medusa.man
- remmina
- uriparser

---

Error logs: `aarch64-darwin`

brutespray
<pre>testing.tRunner.func1.2({0x1039b9ea0, 0x1a089d490050})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x1039b9ea0?, 0x1a089d490050?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x103b12320, 0x103b0b6c8})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/x90skysn3k/brutespray/v2/brute.TestBruteHTTPDigestAuth(0x1a089d49a008)
	/nix/build/nix-17870-2686665868/source/brute/http_auth_test.go:24 +0x3c
testing.tRunner(0x1a089d49a008, 0x103b0b250)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/x90skysn3k/brutespray/v2/brute	0.170s
FAIL</pre>

gtk-frdp
<pre> 1671 |         g_warning (&quot;Content of a directory was requested!&quot;);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/frdp-channel-clipboard.c:1598:41: note: initialize the variable &#x27;stream&#x27; to silence this warning
 1598 |   GFileInputStream               *stream;
      |                                         ^
      |                                          = NULL
../src/frdp-channel-clipboard.c:1716:47: warning: incompatible pointer types passing &#x27;struct fuse_entry_param *&#x27; to parameter of type &#x27;const struct fuse_darwin_entry_param *&#x27; [-Wincompatible-pointer-types]
 1716 |           fuse_reply_entry (request-&gt;request, &amp;entry);
      |                                               ^~~~~~
/nix/store/09981xrj4vhn6lclgd4fbx4v031g8r3q-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1495:2: note: passing argument to parameter here
 1495 |         fuse_reply_entry,
      |         ^
../src/frdp-channel-clipboard.c:1724:46: warning: incompatible pointer types passing &#x27;struct stat *&#x27; to parameter of type &#x27;const struct fuse_darwin_attr *&#x27; [-Wincompatible-pointer-types]
 1724 |           fuse_reply_attr (request-&gt;request, &amp;attr, 1);
      |                                              ^~~~~
/nix/store/09981xrj4vhn6lclgd4fbx4v031g8r3q-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1538:2: note: passing argument to parameter here
 1538 |         fuse_reply_attr,
      |         ^
10 warnings generated.
ninja: build stopped: subcommand failed.</pre>
