From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{18,19,20,21,22}.libllvm: backport Darwin triple parsing
Date: Sun, 16 Aug 2026 22:51:14 +0000
Message-ID: <552069.c5310076760@nixpkgs.nixlore.dev>
In-Reply-To: <552069@nixpkgs.nixlore.dev>
References: <552069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552069#issuecomment-5310076760
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume we’ll want this backport because otherwise 26.05 won’t be able to build from source once macOS 27 releases.
