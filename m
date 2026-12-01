From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Tue, 01 Dec 2026 02:08:42 +0000
Message-ID: <595168.c7298290753@nixpkgs.nixlore.dev>
In-Reply-To: <595168@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168#issuecomment-7298290753
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's my PR, ptal https://github.com/NixOS/nixpkgs/pull/595905
not trying to step on toes, but i think it handles cleanup and some other edge cases a little nicer, and it was tested heavily for the last few weeks in my company's CI.
