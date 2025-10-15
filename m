From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gappa: 1.6.0 -> 1.6.1
Date: Wed, 15 Oct 2025 07:00:50 +0000
Message-ID: <452176.c3404874943@nixpkgs.nixlore.dev>
In-Reply-To: <452176@nixpkgs.nixlore.dev>
References: <452176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452176#issuecomment-3404874943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452176`
Commit: [`e9daeacc1ad0f100f5a3c590adb3a33f901136b1`](https://github.com/NixOS/nixpkgs/commit/e9daeacc1ad0f100f5a3c590adb3a33f901136b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9daeacc1ad0f100f5a3c590adb3a33f901136b1..pull/452176/head))
Merge: [`f04b344c66d83d4df72e5b43d22a3041849cf02a`](https://github.com/NixOS/nixpkgs/commit/f04b344c66d83d4df72e5b43d22a3041849cf02a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18520382739

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452176-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jh5rskpx7bkr0a49mgh7c8h4fh0r908b-gappa-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452176-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iv6b2lmv6z1i53lfnqgzpv4lcxpg288d-gappa-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gappa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gappa

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gappa

---

Error logs: `x86_64-darwin`

gappa
<pre>checking for boost/numeric/interval.hpp... yes
configure: building remake...
remake.cpp:2660:16: warning: &#x27;tempnam&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead. [-Wdeprecated-declarations]
 2660 |         socket_name = tempnam(NULL, &quot;rmk-&quot;);
      |                       ^
/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:302:1: note: &#x27;tempnam&#x27; has been explicitly marked deprecated here
  302 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead.&quot;)
      | ^
/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:200:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  200 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
configure: creating ./config.status
config.status: creating stamp-config_h
config.status: creating Remakefile
config.status: creating config.h
configurePhase completed in 1 minutes 17 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Failed to create server: Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gappa

---

Error logs: `aarch64-darwin`

gappa
<pre>checking for mpfr_snprintf in -lmpfr... yes
checking for boost/numeric/interval.hpp... yes
configure: building remake...
remake.cpp:2660:16: warning: &#x27;tempnam&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead. [-Wdeprecated-declarations]
 2660 |         socket_name = tempnam(NULL, &quot;rmk-&quot;);
      |                       ^
/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:302:1: note: &#x27;tempnam&#x27; has been explicitly marked deprecated here
  302 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead.&quot;)
      | ^
/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:200:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  200 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
configure: creating ./config.status
config.status: creating stamp-config_h
config.status: creating Remakefile
config.status: creating config.h
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Failed to create server: Operation not permitted</pre>
