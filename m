From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-oneapi.base: add stdenv / compiler wrapper
Date: Wed, 22 Apr 2026 10:59:00 +0000
Message-ID: <512223.c4295622754@nixpkgs.nixlore.dev>
In-Reply-To: <512223@nixpkgs.nixlore.dev>
References: <512223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512223#issuecomment-4295622754
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bugfix: mkl-libs would previously pass silently if pkg-config couldn't find any MKL libraries. Added a guard that fails loudly when none are found.

This is quite interesting; the `grep mkl-` should fail if no libs are found, thus aborting the entire build process. It's pretty weird that this is not the case
