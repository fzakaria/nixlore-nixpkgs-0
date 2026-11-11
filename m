From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbsd.makefs: fix build on Linux
Date: Wed, 11 Nov 2026 18:50:18 +0000
Message-ID: <586808.c6804470175@nixpkgs.nixlore.dev>
In-Reply-To: <586808@nixpkgs.nixlore.dev>
References: <586808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586808#issuecomment-6804470175
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is openbsd makefs an important bootstrapping tool such that it should be able to run on a Linux system, or should we mark it as `meta.platforms = lib.platforms.openbsd`?
