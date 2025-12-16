From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] python3Packages.jupyterlab: 4.4.5 -> 4.5.0
Date: Tue, 16 Dec 2025 15:05:56 +0000
Message-ID: <471367.c3661019438@nixpkgs.nixlore.dev>
In-Reply-To: <471367@nixpkgs.nixlore.dev>
References: <471367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471367#issuecomment-3661019438
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bertini97 this looks like a pain as we would need to backport several PRs.
Maintaining the python ecosystem on `master` is already a huge amount of work. Backporting python packages updates to the stable branch is, according to me, out of scope.

I would encourage you to use an unstable channel for your python work.
