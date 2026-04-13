From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: 0.4.0 -> 0.6.0
Date: Mon, 13 Apr 2026 17:56:04 +0000
Message-ID: <504623.c4238516466@nixpkgs.nixlore.dev>
In-Reply-To: <504623@nixpkgs.nixlore.dev>
References: <504623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504623#issuecomment-4238516466
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by adding `--workspace` to cargo build flags:

```
$ tree /nix/store/d870msznzfxw4880rbqm7vkfrl55qwlk-mslicer-0.6.0
/nix/store/d870msznzfxw4880rbqm7vkfrl55qwlk-mslicer-0.6.0
└── bin
    ├── ctb_format
    ├── goo_format
    ├── mslicer
    ├── remote_send
    └── slicer
```
