From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia: init at 4.7.7-unstable-2026-06-11
Date: Thu, 11 Jun 2026 20:43:35 +0000
Message-ID: <530804.c4684892975@nixpkgs.nixlore.dev>
In-Reply-To: <530804@nixpkgs.nixlore.dev>
References: <530804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530804#issuecomment-4684892975
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @spacedentist, I think we would just bump the `noctalia-shell` package though and maybe rename it... not like upstream will keep maintaining v4 (they merged v5 into mainline and renamed the v4 branch to `legacy-v4`, so that tells me they are sunsetting it), so a seperate package doesn't really make sense.

Thanks for taking the time to contribute tho!

Edit: oh and also [this](https://github.com/noctalia-dev/noctalia/commit/3af934e632eb43e6d61393971f6bb5bbe2e90039#diff-eacf0ab76e96de5697de5cdb1dd21fcb8a02ba464f80ad11b930a0b437ca5b80R43-R49) explicitly says they aren't even shipping fixes anymore and they are entirely focused on v5. v4 will soon be obsolete.
