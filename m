From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubefwd: 1.22.5 -> 1.25.9
Date: Sun, 04 Jan 2026 02:33:52 +0000
Message-ID: <476762.c3707551369@nixpkgs.nixlore.dev>
In-Reply-To: <476762@nixpkgs.nixlore.dev>
References: <476762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476762#issuecomment-3707551369
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to use kubefwd on nixos? I got:
```
❯ sudo -E ./results/kubefwd-x86_64-linux/bin/kubefwd services
sudo: preserving the entire environment is not supported, '-E' is ignored
INFO[21:29:38]  _          _           __             _
INFO[21:29:38] | | ___   _| |__   ___ / _|_      ____| |
INFO[21:29:38] | |/ / | | | '_ \ / _ \ |_\ \ /\ / / _  |
INFO[21:29:38] |   <| |_| | |_) |  __/  _|\ V  V / (_| |
INFO[21:29:38] |_|\_\\__,_|_.__/ \___|_|   \_/\_/ \__,_|
INFO[21:29:38]
INFO[21:29:38] Version 1.25.8
INFO[21:29:38] https://kubefwd.com
INFO[21:29:38]
INFO[21:29:38] Starting in idle mode - API enabled, waiting for namespaces/services via API
INFO[21:29:38] Loaded hosts file /etc/hosts
INFO[21:29:38] HostFile management: Original hosts backup already exists at /root/hosts.original (created 2026-01-03 21:28:51). Use -b to create a fresh backup.
FATA[21:29:38] Failed to setup API network: failed to add hosts entry: open /etc/hosts: read-only file system
```
same as #420646
