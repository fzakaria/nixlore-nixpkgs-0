From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdadm: 4.3 -> 4.4
Date: Tue, 30 Sep 2025 15:51:49 +0000
Message-ID: <438382.c3352833514@nixpkgs.nixlore.dev>
In-Reply-To: <438382@nixpkgs.nixlore.dev>
References: <438382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438382#issuecomment-3352833514
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I regret to inform you that `nixosTests.systemd-initrd-swraid` passes before this PR and fails afterwards. It's the only integration test of `mdadm` in the `nixos/` directory, I think.
