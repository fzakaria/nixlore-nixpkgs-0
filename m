From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: move lib-tests into regular nixpkgs tests attrs set
Date: Mon, 15 Dec 2025 21:12:26 +0000
Message-ID: <471130.c3657627204@nixpkgs.nixlore.dev>
In-Reply-To: <471130@nixpkgs.nixlore.dev>
References: <471130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471130#issuecomment-3657627204
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you want to do that because you saw the lib tests fail on different platforms? Or just for consistency?

Mainly for consistency and wanting to reduce the amount of jobs that get added on in `release.nix` as I think it's valuable to have the least possible difference between our different entry points.
