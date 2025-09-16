From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libapparmor: 4.1.1 -> 4.1.2
Date: Tue, 16 Sep 2025 07:44:18 +0000
Message-ID: <442481.c3296319436@nixpkgs.nixlore.dev>
In-Reply-To: <442481@nixpkgs.nixlore.dev>
References: <442481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442481#issuecomment-3296319436
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So turns out the commit fixing the musl test also is a security fix, because mmap permissions would not reliably be applied: https://gitlab.com/apparmor/apparmor/-/issues/528#note_2721559918

Retroactively adding security and backport tags
