From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Thu, 29 Oct 2026 13:54:50 +0000
Message-ID: <578004.c6498591276@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#issuecomment-6498591276
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what `opensnitch-ebpf` does, but it only provides some `.o` files:

```
/nix/store/kmppqar8f5a1gpwqb09pssn9vbzyfa1y-opensnitch_ebpf-1.8.0-6.18.59
└── etc
    └── opensnitchd
        ├── opensnitch-dns.o
        ├── opensnitch.o
        └── opensnitch-procs.o
```
