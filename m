From: "mroboff" <mroboff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vm-curator: init at 0.4.7
Date: Sat, 14 Feb 2026 07:56:04 +0000
Message-ID: <490323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490323
X-GitHub-Login: mroboff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [vm-curator](https://github.com/mroboff/vm-curator), a feature-rich TUI application for managing QEMU/KVM virtual machines.

Features include:
- Automatic VM discovery and hierarchical organization by OS family
- 5-step VM creation wizard with 121 pre-configured OS profiles
- Snapshot management (create, restore, delete)
- USB passthrough with persistent configuration
- 3D graphics acceleration with NVIDIA GPUs
- 238 OS metadata entries with ASCII art for 50+ operating systems
- Full CLI for scripting (list, launch, info, snapshot, emulators)

## Things done

- Built on x86_64-linux: **yes**
- Tested `vm-curator --help`, `vm-curator list`, `vm-curator emulators`: **all pass**
- All 77 cargo tests pass during build

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/490323
base-commit: 8d92991a187ed11bfdf77b436c37cd3af6d1a367
