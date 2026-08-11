From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tmpfiles: add provision.conf
Date: Tue, 11 Aug 2026 15:41:57 +0000
Message-ID: <543333.c5255391910@nixpkgs.nixlore.dev>
In-Reply-To: <543333@nixpkgs.nixlore.dev>
References: <543333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543333#issuecomment-5255391910
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a little awkward that `provision.conf` has a line for `/etc/hosts` when NixOS will already be managing that as an `environment.etc` thing, but that should be harmless; the line will just be silently ignored. But yea we should probably remove the redundant SSH module code.
