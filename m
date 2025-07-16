From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uboot: add parallelization and makeFlags to configurePhase
Date: Wed, 16 Jul 2025 03:44:49 +0000
Message-ID: <425634.c3076627668@nixpkgs.nixlore.dev>
In-Reply-To: <425634@nixpkgs.nixlore.dev>
References: <425634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425634#issuecomment-3076627668
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The configure phase was not respecting ... the enableParallelBuilding setting.

Isn't the autoconf-generated `configure` always single-threaded?
