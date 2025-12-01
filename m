From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Mon, 01 Dec 2025 14:49:28 +0000
Message-ID: <466666.r3525372326@nixpkgs.nixlore.dev>
In-Reply-To: <466666@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#pullrequestreview-3525372326
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We shouldn't need this everywhere, please adjust. You'll also have to revert the removal of the prepended path string due to qemu_kvm not having a bin directory.
