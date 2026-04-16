From: "aiwao" <aiwao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] css-variables-language-server: init at 2.8.4
Date: Thu, 16 Apr 2026 10:36:16 +0000
Message-ID: <510553.c4259347987@nixpkgs.nixlore.dev>
In-Reply-To: <510553@nixpkgs.nixlore.dev>
References: <510553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510553#issuecomment-4259347987
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510553`
Commit: `309f4759048bad419e2fac296b20bc56cd2b3294`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- css-variables-language-server

---

Error logs: `x86_64-linux`

css-variables-language-server
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/2zn45rz1wgg7gsp34bpmc9y8njjlcn44-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/p698ygkv0nqcrawxpx4fpssshm51myig-css-variables-language-server-2.8.4-npm-deps/package-lock.json

thread &#x27;main&#x27; (24) panicked at src/main.rs:326:58:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>
