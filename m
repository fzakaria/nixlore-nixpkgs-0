From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Add info output + add myself as maintainer
Date: Thu, 10 Dec 2026 16:49:11 +0000
Message-ID: <487343.c7593472627@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343#issuecomment-7593472627
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I had to replace `emacs-nox` with `pkgsBuildBuild.emacs-nox` as the former fails to be built in cross setup due to `libgccjit`.
