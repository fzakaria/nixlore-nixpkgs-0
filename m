From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: wrap app binary into bin on darwin
Date: Fri, 06 Mar 2026 15:07:23 +0000
Message-ID: <489379.c4012291511@nixpkgs.nixlore.dev>
In-Reply-To: <489379@nixpkgs.nixlore.dev>
References: <489379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489379#issuecomment-4012291511
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489379 --extra-nixpkgs-config '{ allowInsecurePredicate = _: true; }'`
Commit: `4f3d4e9329f9f5d1d5667531b457e9694aec8bc2`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nheko
- nixpkgs-manual

---
```
./result
├── Applications
│   └── nheko.app
│       └── Contents
│           ├── Info.plist
│           ├── MacOS
│           │   ├── .nheko-wrapped
│           │   └── nheko
│           └── Resources
│               └── nheko.icns
└── bin
    └── nheko
```
