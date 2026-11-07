From: "EsAu79p" <EsAu79p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsilence: add missing dependency pkg-resources-backport
Date: Sat, 07 Nov 2026 19:05:53 +0000
Message-ID: <584606.c6711743370@nixpkgs.nixlore.dev>
In-Reply-To: <584606@nixpkgs.nixlore.dev>
References: <584606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584606#issuecomment-6711743370
X-GitHub-Login: EsAu79p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the change does build, the package does not work, I think perhaps setuptools_80 should be added to the dependencies and not just build-system, that at least looked to work locally.
