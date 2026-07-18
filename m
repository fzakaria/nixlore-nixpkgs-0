From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sat, 18 Jul 2026 22:00:56 +0000
Message-ID: <524417.c5013088832@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-5013088832
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through the extensions, the three I will be extending with age support are pass-genphrase, pass-update and maybe pass-tomb.

Pass-checkup is archived and superseded by pass-audit, which is written in python, similar to pass import. Both are nice to have, but not worth it for me. As for pass file, I don't see much use there, just encrypt it directly with age.
