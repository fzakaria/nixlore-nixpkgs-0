From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: enable RDMA for all supported platforms
Date: Thu, 03 Sep 2026 14:41:06 +0000
Message-ID: <524657.c5527442158@nixpkgs.nixlore.dev>
In-Reply-To: <524657@nixpkgs.nixlore.dev>
References: <524657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524657#issuecomment-5527442158
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've just built a perl-less rdma-core locally by removing `perl` from its `buildInputs` (+ the postInstall/fixup), and it builds fine. probably wants some manual testing, but i think we could factor out a `rdma-core` (perl-less) and a `rdma-core-full` (includes the perl bits)
