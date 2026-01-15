From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean: fix build with GCC 15
Date: Thu, 15 Jan 2026 03:27:53 +0000
Message-ID: <480010.c3752742815@nixpkgs.nixlore.dev>
In-Reply-To: <480010@nixpkgs.nixlore.dev>
References: <480010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480010#issuecomment-3752742815
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480010`
Commit: `7f87b7b795b49aa1f620b67ae42f03dcaa8d7e11`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- lean (lean3)

---

Error logs: `aarch64-darwin`

lean
<pre>   99 |   virtual std::string to_string() {return &quot;hook&quot;;}
      |                       ^
4 warnings generated.
In file included from /nix/var/nix/builds/nix-28260-3529442510/source/src/frontends/lean/user_command.cpp:18:
In file included from /nix/var/nix/builds/nix-28260-3529442510/source/src/frontends/lean/elaborator.h:17:
In file included from /nix/var/nix/builds/nix-28260-3529442510/source/src/frontends/lean/info_manager.h:17:
/nix/var/nix/builds/nix-28260-3529442510/source/src/frontends/lean/widget.h:127:8: warning: &#x27;reconcile&#x27; overrides a member function but is not marked &#x27;override&#x27; [-Winconsistent-missing-override]
  127 |   void reconcile(vdom const &amp; old);
      |        ^
/nix/var/nix/builds/nix-28260-3529442510/source/src/frontends/lean/widget.h:43:16: note: overridden virtual function is here
   43 |   virtual void reconcile(vdom const &amp;) { }
      |                ^
4 warnings generated.
4 warnings generated.
4 warnings generated.
8 warnings generated.
3 warnings generated.
4 warnings generated.
[ 55%] Built target lean_frontend
make: *** [Makefile:166: all] Error 2</pre>
