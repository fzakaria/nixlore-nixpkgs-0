From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] home-assistant: 2025.10.4 -> 2025.11.0
Date: Thu, 06 Nov 2025 03:11:11 +0000
Message-ID: <457380.c3494668149@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380#issuecomment-3494668149
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are all of them too expensive?

```
┏━━━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━┓
┃ Package         ┃ Current                   ┃ Wanted ┃
┡━━━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━━━━━━━━━━━━━━╇━━━━━━━━┩
│ anthropic       │ 0.62.0                    │ 0.69.0 │ requires newer inline-snapshot verison
│ clx-sdk-xms     │ 0-unstable-2017-01-23     │ 1.0.0  │ newer?
│ concord232      │ 0.15                      │ 0.15.1 │
│ openai          │ 1.101.0                   │ 2.2.0  │
│ pillow          │ 11.3.0                    │ 12.0.0 │ staging-next
│ proxmoxer       │ 2.2.0-unstable-2025-02-18 │ 2.0.1  │ newer
│ psutil          │ 7.1.0                     │ 7.1.2  │ staging-next
│ pynacl          │ 1.5.0                     │ 1.6.0  │ staging-next
│ pyps4-2ndscreen │ 2ndscreen-1.3.1           │ 1.3.1  │ bug
│ russound        │ 0.1.8                     │ 0.2.0  │
└─────────────────┴───────────────────────────┴────────┘
