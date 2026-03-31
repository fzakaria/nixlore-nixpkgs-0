From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: 0.4.0 -> 0.6.0
Date: Tue, 31 Mar 2026 17:56:40 +0000
Message-ID: <504623.c4164400936@nixpkgs.nixlore.dev>
In-Reply-To: <504623@nixpkgs.nixlore.dev>
References: <504623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504623#issuecomment-4164400936
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current version:
```
$ tree /nix/store/1cigp6sn87372zxz0mjvkv959ia1cizy-mslicer-0.4.0
/nix/store/1cigp6sn87372zxz0mjvkv959ia1cizy-mslicer-0.4.0
└── bin
    ├── ctb_format
    ├── goo_format
    ├── mslicer
    ├── remote_send
    └── slicer
```

new version:
```
$ tree /nix/store/v51crgnb8zf8rw5c1wndym6hk5mswijb-mslicer-0.6.0
/nix/store/v51crgnb8zf8rw5c1wndym6hk5mswijb-mslicer-0.6.0
└── bin
    └── mslicer
```

marking as draft until i sort out why the other binaries are no longer shipped, and what to do about that, if anything.
