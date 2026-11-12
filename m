From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-wrapper-integrity: why it applies to pkgs.writeShellApplication??
Date: Thu, 12 Nov 2026 08:28:16 +0000
Message-ID: <587047.c6818667539@nixpkgs.nixlore.dev>
In-Reply-To: <587047@nixpkgs.nixlore.dev>
References: <587047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587047#issuecomment-6818667539
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You somewhere have `security.wrappers.<name>.source = lib.getExe notify-system;` or something like that
