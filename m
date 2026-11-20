From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: fix build with gcc16
Date: Fri, 20 Nov 2026 17:10:07 +0000
Message-ID: <590625.r5996059677@nixpkgs.nixlore.dev>
In-Reply-To: <590625@nixpkgs.nixlore.dev>
References: <590625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590625#pullrequestreview-5996059677
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It' wouldn't be fair to suddenly jump in and request a larger change mid-ZHF, but I think directly passing the scons arguments rather than patching the Makefile would be better.

But it does fix the build, and it can changed later.

Reviewed-by: tilpner <tilpner@users.noreply.github.com>
