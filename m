From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix build against CUDA 13.3+
Date: Fri, 09 Oct 2026 07:06:52 +0000
Message-ID: <568676.c6076182849@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676#issuecomment-6076182849
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I solved the mystery. The fix was merged in a353e912e5c2, part of #566302, which was merged just yesterday.

Either way, this PR is no longer necessary.
