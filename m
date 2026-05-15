From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.4.12.1 -> 0.4.13.1
Date: Fri, 15 May 2026 19:16:45 +0000
Message-ID: <520346.c4462690223@nixpkgs.nixlore.dev>
In-Reply-To: <520346@nixpkgs.nixlore.dev>
References: <520346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520346#issuecomment-4462690223
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520346`
Commit: [`4d236438f6ae329cb2cd1c441da2fff5c7cbb470`](https://github.com/NixOS/nixpkgs/commit/4d236438f6ae329cb2cd1c441da2fff5c7cbb470) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d236438f6ae329cb2cd1c441da2fff5c7cbb470..pull/520346/head))
Merge: [`695ce42b4eeaafa99226adf0b72750c518d0aca8`](https://github.com/NixOS/nixpkgs/commit/695ce42b4eeaafa99226adf0b72750c518d0aca8)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25936511437

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lmstudio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lmstudio

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lmstudio

---

Error logs: `aarch64-darwin`

lmstudio
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/imncm8719gvq7f5rnianfl3zdjphh5gv-LM-Studio-0.4.13-1-arm64.dmg
Creating temp directory
Mounting DMG file into &quot;/tmp/nix-WJHuBcX5p9&quot;
/nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup: line 278: /usr/bin/hdiutil: Operation not permitted
Copying extracted content into &quot;sourceRoot&quot;
cp: cannot stat &#x27;/tmp/nix-WJHuBcX5p9/LM Studio.app&#x27;: No such file or directory
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/imncm8719gvq7f5rnianfl3zdjphh5gv-LM-Studio-0.4.13-1-arm64.dmg
Ejecting temp directory
/nix/store/5qpb391n5rpgdi95j6sczjsplkkgw2v1-stdenv-darwin/setup: line 271: /usr/bin/hdiutil: Operation not permitted</pre>
