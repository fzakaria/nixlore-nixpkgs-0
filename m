From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add patch to remove bad test on aarch64
Date: Fri, 15 May 2026 00:09:21 +0000
Message-ID: <520114.c4455728322@nixpkgs.nixlore.dev>
In-Reply-To: <520114@nixpkgs.nixlore.dev>
References: <520114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520114#issuecomment-4455728322
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I just saw that you got access to the builder- I was a couple seconds away from adding a commit that removes the patch, modifies the test file to set `eps = 1e-14`, and adds a temporary test just for `DeterminantalRepresentations` so that I could use `nixpkg-gha` to run it.  I assume if you can use the builder, I don't need to do this?
