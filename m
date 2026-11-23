From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-copilot-app: 1.1.32 -> 1.6.2
Date: Mon, 23 Nov 2026 20:21:16 +0000
Message-ID: <592113.c7112946811@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113#issuecomment-7112946811
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592113`
Commit: `c512c27f2e1eb1a8ab0894062dd241e3c0517c08`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- github-copilot-app

---

github-copilot-app
<pre>    libgcc_s.so.1 -&gt; found: /nix/store/qk6cz4ba571znqrsyhma192y8h50yi05-gcc-16.2.0-libgcc/lib
setting RPATH to: /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib:/nix/store/qk6cz4ba571znqrsyhma192y8h50yi05-gcc-16.2.0-libgcc/lib:$ORIGIN:/nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib
searching for dependencies of /nix/store/qa1m30kvk4hxlgdknlxzr6hw2rhsmy2w-github-copilot-app-1.4.3/lib/GitHub Copilot/libfoundry_local.so
    libonnxruntime-genai.so -&gt; found: /nix/store/qa1m30kvk4hxlgdknlxzr6hw2rhsmy2w-github-copilot-app-1.4.3/lib/GitHub Copilot
    libonnxruntime.so.1 -&gt; not found!
    libatomic.so.1 -&gt; found: /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib
    libstdc++.so.6 -&gt; found: /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/qk6cz4ba571znqrsyhma192y8h50yi05-gcc-16.2.0-libgcc/lib
setting RPATH to: /nix/store/qa1m30kvk4hxlgdknlxzr6hw2rhsmy2w-github-copilot-app-1.4.3/lib/GitHub Copilot:/nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib:/nix/store/qk6cz4ba571znqrsyhma192y8h50yi05-gcc-16.2.0-libgcc/lib:$ORIGIN:/nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib
searching for dependencies of /nix/store/qa1m30kvk4hxlgdknlxzr6hw2rhsmy2w-github-copilot-app-1.4.3/lib/GitHub Copilot/native-plugins/libgithub_app_linux_pulse_plugin.so
    libpulse-simple.so.0 -&gt; not found!
    libpulse.so.0 -&gt; not found!
    libgcc_s.so.1 -&gt; found: /nix/store/qk6cz4ba571znqrsyhma192y8h50yi05-gcc-16.2.0-libgcc/lib
setting RPATH to: /nix/store/qk6cz4ba571znqrsyhma192y8h50yi05-gcc-16.2.0-libgcc/lib:$ORIGIN:/nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libonnxruntime.so.1 wanted by /nix/store/qa1m30kvk4hxlgdknlxzr6hw2rhsmy2w-github-copilot-app-1.4.3/lib/GitHub Copilot/libfoundry_local.so
error: auto-patchelf could not satisfy dependency libpulse-simple.so.0 wanted by /nix/store/qa1m30kvk4hxlgdknlxzr6hw2rhsmy2w-github-copilot-app-1.4.3/lib/GitHub Copilot/native-plugins/libgithub_app_linux_pulse_plugin.so
error: auto-patchelf could not satisfy dependency libpulse.so.0 wanted by /nix/store/qa1m30kvk4hxlgdknlxzr6hw2rhsmy2w-github-copilot-app-1.4.3/lib/GitHub Copilot/native-plugins/libgithub_app_linux_pulse_plugin.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
