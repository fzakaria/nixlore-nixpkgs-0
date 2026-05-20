From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] casacore,casacpp: fix build on darwin
Date: Wed, 20 May 2026 06:11:22 +0000
Message-ID: <522111.c4495090283@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111#issuecomment-4495090283
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this is an issue with implicit copy of a std::unique_ptr on libc++ on apple sdk 26.

I suspect it’s related to clang, since the same error also occurs on linux when using `clangStdenv`.
