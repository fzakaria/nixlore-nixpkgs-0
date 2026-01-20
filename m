From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 08:40:09 +0000
Message-ID: <479581.c3771682067@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3771682067
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to recap:

I think that my usecase, running Nixpkgs on darwin-aarch64, and emulating x86_64 Linux with QEMU might be quite niche, but the what I understand about the additional guest agents package (not much), they are meant exactly for the cross-arch cases like this. Having them available would be indeed helpful, and if they don't work just installed as a separate package, having a lima-full would be indeed helpful.

However, it also makes me think that it isn't desirable that the packages don't work as-is. Is the original split between the Lima main package and the additional guest agents, warranted? Should the guest agents package be tweaked to be more "Nix aware" so that it would work correctly?
