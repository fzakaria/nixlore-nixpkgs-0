From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Thu, 09 Oct 2025 16:55:15 +0000
Message-ID: <449945.r3319840830@nixpkgs.nixlore.dev>
In-Reply-To: <449945@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#pullrequestreview-3319840830
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please retarget to `staging-nixos` since this causes a rebuild of all nixos tests.
Everything in there will usually be merged with the next kernel update, i.e. ~weekly.

See also https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests
