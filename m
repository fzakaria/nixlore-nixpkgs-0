From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: fix build (broken hash)
Date: Thu, 28 May 2026 07:28:10 +0000
Message-ID: <524297.c4561708969@nixpkgs.nixlore.dev>
In-Reply-To: <524297@nixpkgs.nixlore.dev>
References: <524297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524297#issuecomment-4561708969
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue why this happens. Maybe something related to git submodules? Shouldn't be though because they are pinned by git internally. 

Ofborg build for x86 passed, but aarch64 failed with hash mismatch... Architecture related `fetchgit` or Git bug? Strange because I get a different hash error on x86 localy, meaning ofborg build should fail...
