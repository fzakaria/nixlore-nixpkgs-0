From: "andsens" <andsens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Tue, 14 Oct 2025 09:09:09 +0000
Message-ID: <449945.c3400848688@nixpkgs.nixlore.dev>
In-Reply-To: <449945@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#issuecomment-3400848688
X-GitHub-Login: andsens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally `fileSystems."/".autoResize` and `boot.growPartition` should be enabled as well, otherwise the booted system will simply run with the original size of the backing disk.
