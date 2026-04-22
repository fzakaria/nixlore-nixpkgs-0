From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.11 -> 1.3.13
Date: Wed, 22 Apr 2026 15:14:01 +0000
Message-ID: <508770.c4297454544@nixpkgs.nixlore.dev>
In-Reply-To: <508770@nixpkgs.nixlore.dev>
References: <508770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508770#issuecomment-4297454544
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpks-review-gha` is unable to finish the build for `aarch64-linux`. So, I'm pasting the results for the other platforms manually:

### `aarch64-darwin`

﻿2026-04-20T12:48:18.8883400Z   :white_check_mark: 10 packages built:

- atuin-desktop
- bun
- duplicati
- filen-cli
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop

### `x86_64-darwin`

  :white_check_mark: 7 packages built:

- atuin-desktop
- duplicati
- filen-cli
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev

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
- filen-cli
- gleam
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- opencode-desktop
- surrealist
- windmill

---

Error logs: `x86_64-linux`

gitlab-duo
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/apswddqpzvfxq75pqj0kf0p440f3vfrh-gitlab-duo-8.67.0
shrinking /nix/store/apswddqpzvfxq75pqj0kf0p440f3vfrh-gitlab-duo-8.67.0/bin/duo
checking for references to /build/ in /nix/store/apswddqpzvfxq75pqj0kf0p440f3vfrh-gitlab-duo-8.67.0...
patching script interpreter paths in /nix/store/apswddqpzvfxq75pqj0kf0p440f3vfrh-gitlab-duo-8.67.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.67.0 in the output of the command /nix/store/apswddqpzvfxq75pqj0kf0p440f3vfrh-gitlab-duo-8.67.0/bin/duo --version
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

Bun v1.3.13 (Linux x64)</pre>
