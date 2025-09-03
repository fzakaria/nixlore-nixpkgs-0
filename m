From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.15.0 -> 10.15.1
Date: Wed, 03 Sep 2025 07:23:53 +0000
Message-ID: <439369.c3248010476@nixpkgs.nixlore.dev>
In-Reply-To: <439369@nixpkgs.nixlore.dev>
References: <439369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439369#issuecomment-3248010476
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`n8n` ran out of memory, it should be all good

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439369`
Commit: `5ec39cb50aace3538e45480e38f0c8fd849c9180`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- n8n

  :white_check_mark: 55 packages built:

- apache-answer
- authelia
- bash-language-server
- bumpp
- equibop
- equicord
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
- homer
- legcord
- memos
- moonlight
- ni
- openlist
- paperless-ngx
- paperless-ngx.dist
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
<pre>@n8n/chat:build:  3: 0x116dd0b v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [node]
@n8n/chat:build:  4: 0x13b9df7  [node]
@n8n/chat:build:  5: 0x13b9e38 v8::internal::Heap::ReportIneffectiveMarkCompactIfNeeded() [node]
@n8n/chat:build:  6: 0x13d25ce  [node]
@n8n/chat:build:  7: 0x13d5008  [node]
@n8n/chat:build:  8: 0x1ce7013  [node]
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build: ERROR: command finished with error: command (/build/source/packages/frontend/@n8n/chat) /nix/store/f4jcc65w5jx40pjbn993ghbklp6lwc08-pnpm-10.15.1/bin/pnpm run build exited (1)
@n8n/chat#build: command (/build/source/packages/frontend/@n8n/chat) /nix/store/f4jcc65w5jx40pjbn993ghbklp6lwc08-pnpm-10.15.1/bin/pnpm run build exited (1)

 Tasks:    27 successful, 29 total
Cached:    0 cached, 29 total
  Time:    7m42.964s
Failed:    @n8n/chat#build

    ...Finishing writing to cache...
>   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
 ELIFECYCLE  Command failed with exit code 1.</pre>
