From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cxxopts: fix broken pkgconfig dependency on icu-cu
Date: Tue, 07 Oct 2025 10:22:57 +0000
Message-ID: <449312.c3376227700@nixpkgs.nixlore.dev>
In-Reply-To: <449312@nixpkgs.nixlore.dev>
References: <449312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449312#issuecomment-3376227700
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `tremotesf` at the moment as Qt uses a different version of icu-uc it seems?

Will investigate
