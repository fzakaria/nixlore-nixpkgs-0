From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 12:25:45 +0000
Message-ID: <487497.rc3435733743@nixpkgs.nixlore.dev>
In-Reply-To: <487497.patch.8570bbef35ee@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.patch.8570bbef35ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r3435733743
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix

This should be systemdLibs and not systemd probably?
