From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.14.0 -> 10.15.0
Date: Sat, 23 Aug 2025 13:38:36 +0000
Message-ID: <435718.c3216998379@nixpkgs.nixlore.dev>
In-Reply-To: <435718@nixpkgs.nixlore.dev>
References: <435718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435718#issuecomment-3216998379
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll retry the failed ones, probably was OOM killed

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435718`
Commit: `601a1d80f1921210569ef3cdf96309ddac8539ed`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- n8n
- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 50 packages built:

- apache-answer
- authelia
- bash-language-server
- bumpp
- fedistar
- folo
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gale
- gitify
- gui-for-clash
- gui-for-singbox
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- legcord
- memos
- moonlight
- ni
- openlist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- signal-desktop
- splayer
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- vue-language-server
- webcord-vencord
- youtube-music
- zipline

---

Error logs: `x86_64-linux`

n8n
<pre>@n8n/chat:build:  2: 0x116d920 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [node]
@n8n/chat:build:  3: 0x116dd0b v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [node]
@n8n/chat:build:  4: 0x13b9df7  [node]
@n8n/chat:build:  5: 0x13b9e38 v8::internal::Heap::ReportIneffectiveMarkCompactIfNeeded() [node]
@n8n/chat:build:  6: 0x13d25ce  [node]
@n8n/chat:build:  7: 0x13d5008  [node]
@n8n/chat:build:  8: 0x1ce7013  [node]
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build: ERROR: command finished with error: command (/build/source/packages/frontend/@n8n/chat) /nix/store/r2n3dbbp0djly6wjxx43sbffaq3abjpy-pnpm-10.15.0/bin/pnpm run build exited (1)
@n8n/chat#build: command (/build/source/packages/frontend/@n8n/chat) /nix/store/r2n3dbbp0djly6wjxx43sbffaq3abjpy-pnpm-10.15.0/bin/pnpm run build exited (1)

 Tasks:    26 successful, 28 total
Cached:    0 cached, 28 total
  Time:    4m42.689s
Failed:    @n8n/chat#build

    ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
 ELIFECYCLE  Command failed with exit code 1.</pre>
