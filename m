From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Wed, 15 Jul 2026 07:40:39 +0000
Message-ID: <541354.c4978072188@nixpkgs.nixlore.dev>
In-Reply-To: <541354@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#issuecomment-4978072188
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean no, but the behavior is the same in this regard, no? It traverses a graph of builds and searches machines that are suitable for building something. Whether that's a native machine or a machine with binfmt (that you also indicate by supported systems in your machines configuration) is pretty much a detail.
