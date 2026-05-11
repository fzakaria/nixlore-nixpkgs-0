From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Mon, 11 May 2026 11:18:20 +0000
Message-ID: <517946.c4420180255@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4420180255
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, I know this is really late but can we pull https://github.com/NixOS/nixpkgs/pull/514839 to `staging-next` too? The reasoning is in https://github.com/NixOS/nixpkgs/issues/513348 and in the PR, but TL;DR there is a big performance regression after the `groff: 1.23 -> 1.24.1` commit making `manpage` generation much slower.

This is particularly affecting `man 5 configuration.nix` badly in the `*-unstable` channels, and since this is the last `staging-next` before the 26.05 release I would like to backport https://github.com/NixOS/nixpkgs/pull/514839 or we will have the same regression affecting the next stable release.
