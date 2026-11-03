From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: use the release tarball instead of pandoc
Date: Tue, 03 Nov 2026 12:39:25 +0000
Message-ID: <582669.c6604004821@nixpkgs.nixlore.dev>
In-Reply-To: <582669@nixpkgs.nixlore.dev>
References: <582669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582669#issuecomment-6604004821
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing pandoc also reduces the critical chain quiet a bit when it comes to security updates... GHC + libs take quiet a bit to compile.
