From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Thu, 11 Jun 2026 21:42:57 +0000
Message-ID: <530106.c4685364811@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4685364811
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more potential users:
- [x] `gamemode`
  - https://github.com/search?q=repo%3AFeralInteractive%2Fgamemode%20pkexec&type=code
  - https://github.com/NixOS/nixpkgs/blob/a799d3e3886da994fa307f817a6bc705ae538eeb/nixos/modules/programs/gamemode.nix#L77-L90
- [ ] `nixos/tests/input-remapper.nix` haunted, feel free to ignore
- [ ] `virtualization.vmware`
  - closed source
  - https://github.com/NixOS/nixpkgs/blob/90adbfd087a37cbd9b3cb2bea620f953a2d792c0/pkgs/by-name/vm/vmware-workstation/package.nix#L357-L361
  - https://github.com/NixOS/nixpkgs/blob/a799d3e3886da994fa307f817a6bc705ae538eeb/nixos/modules/virtualisation/vmware-host.nix#L19
