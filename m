From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icestorm: 2020.12.04 -> 0-unstable-2025-06-03
Date: Tue, 05 Aug 2025 11:34:39 +0000
Message-ID: <430846.c3154839093@nixpkgs.nixlore.dev>
In-Reply-To: <430846@nixpkgs.nixlore.dev>
References: <430846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430846#issuecomment-3154839093
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope I resolved the build failure on Darwin. (I cannot test this locally.)

The `icebox/Makefile` assumed that BSD `sed` is used on Darwin, while we use GNU `sed` there as well. These two behave differently when using the non-standard `-i` flag.
