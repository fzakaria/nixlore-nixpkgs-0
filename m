From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Wed, 20 Aug 2025 17:41:23 +0000
Message-ID: <429972.c3207441601@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3207441601
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imo, until we have a "good" fix (removing the wild propagation on static in favor of pkg-config tricks (https://github.com/NixOS/nixpkgs/pull/394607, https://github.com/NixOS/nixpkgs/pull/394610 ?), we should just not do the disallowed requisites check on static.
