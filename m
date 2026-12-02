From: "kornholi" <kornholi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: use ld.bfd over ld.gold on Linux
Date: Wed, 02 Dec 2026 09:14:10 +0000
Message-ID: <596401.r6147805094@nixpkgs.nixlore.dev>
In-Reply-To: <596401@nixpkgs.nixlore.dev>
References: <596401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596401#pullrequestreview-6147805094
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I really need to push up the change to parallelize LTO. Did you happen to compare the link times at all? This build already takes hours and I don't want to make it much worse in the meantime.

Reviewed-by: kornholi <kornholi@users.noreply.github.com>
