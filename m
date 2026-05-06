From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freerdp: 3.24.2 -> 3.26.0
Date: Wed, 06 May 2026 16:31:31 +0000
Message-ID: <512944.c4390095216@nixpkgs.nixlore.dev>
In-Reply-To: <512944@nixpkgs.nixlore.dev>
References: <512944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512944#issuecomment-4390095216
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512944`
Commit: [`6576f1143d932bb02c8dd312f8483f8ccdae9b3b`](https://github.com/NixOS/nixpkgs/commit/6576f1143d932bb02c8dd312f8483f8ccdae9b3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6576f1143d932bb02c8dd312f8483f8ccdae9b3b..pull/512944/head))
Merge: [`39e9f57b7fac50eb4a38ea90ee3f38fb9be59dd6`](https://github.com/NixOS/nixpkgs/commit/39e9f57b7fac50eb4a38ea90ee3f38fb9be59dd6)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25446891746

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- brutespray
- crowbar
- crowbar.dist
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
- medusa
- medusa.man
- phosh
- phosh-mobile-settings
- remmina
- weston
- winboat
- x11docker
- xwayland-run
- xwayland-run.man

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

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
- medusa
- medusa.man
- phosh
- phosh-mobile-settings
- remmina
- weston
- x11docker
- xwayland-run
- xwayland-run.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- brutespray
- gtk-frdp

  :white_check_mark: 4 packages built:

- freerdp
- medusa
- medusa.man
- remmina

---

Error logs: `aarch64-darwin`

brutespray
<pre>testing.tRunner.func1.2({0x1066720e0, 0x6d8d829d7bd0})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x1066720e0?, 0x6d8d829d7bd0?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1067cada0, 0x1067c40a8})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/x90skysn3k/brutespray/v2/brute.TestBruteHTTPDigestAuth(0x6d8d82d86b48)
	/nix/build/nix-10345-222257733/source/brute/http_auth_test.go:24 +0x3c
testing.tRunner(0x6d8d82d86b48, 0x1067c3c30)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/x90skysn3k/brutespray/v2/brute	0.158s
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
11 warnings generated.
ninja: build stopped: subcommand failed.</pre>
