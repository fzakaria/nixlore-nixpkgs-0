From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: fix build (on staging) by removing duplicate patch
Date: Mon, 10 Nov 2025 00:18:22 +0000
Message-ID: <460190.c3508996741@nixpkgs.nixlore.dev>
In-Reply-To: <460190@nixpkgs.nixlore.dev>
References: <460190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460190#issuecomment-3508996741
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using `git revert 5aadca9efb935cc56866c5ecf52d0d1070b1df88` and optionally change the commit heading?

This adds the line `This reverts commit 5aadca9efb935cc56866c5ecf52d0d1070b1df88` in the commit message and make it more trackable.
