From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.10 -> 1.3.11
Date: Wed, 25 Mar 2026 17:46:36 +0000
Message-ID: <501259.c4128533691@nixpkgs.nixlore.dev>
In-Reply-To: <501259@nixpkgs.nixlore.dev>
References: <501259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501259#issuecomment-4128533691
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501259`
Commit: `7149c06513f335be57f26fcbbbe34afda923882b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gitlab-duo
- swagger-typescript-api

  :white_check_mark: 15 packages built:

- atuin-desktop
- balatro-mod-manager
- bun
- convertx
- duplicati
- equibop
- gleam
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- nixpkgs-manual
- opencode
- opencode-desktop
- surrealist
- vimPlugins.opencode-nvim
- windmill

---

Error logs: `x86_64-linux`

gitlab-duo
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/7p5f46xqrah5xkjcvbsimy5dln62ykv2-gitlab-duo-8.67.0
shrinking /nix/store/7p5f46xqrah5xkjcvbsimy5dln62ykv2-gitlab-duo-8.67.0/bin/duo
checking for references to /build/ in /nix/store/7p5f46xqrah5xkjcvbsimy5dln62ykv2-gitlab-duo-8.67.0...
patching script interpreter paths in /nix/store/7p5f46xqrah5xkjcvbsimy5dln62ykv2-gitlab-duo-8.67.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.67.0 in the output of the command /nix/store/7p5f46xqrah5xkjcvbsimy5dln62ykv2-gitlab-duo-8.67.0/bin/duo --version
323003 |   }
323004 |   enhanceDscWithOpenTelemetryRootSpanName(client);
323005 |   setupEventContextTrace(client);
323006 |   return client;
323007 | }
323008 | function validateOpenTelemetrySetup() {
         ^
SyntaxError: Cannot declare a function that shadows a let/const/class/function variable &#x27;_init&#x27;.
      at &lt;parse&gt; (/$bunfs/root/duo-linux-x64:323008:1)
      at native:11:43

Bun v1.3.11 (Linux x64)</pre>
