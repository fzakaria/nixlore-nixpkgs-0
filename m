From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.31.0 -> 1.31.1
Date: Sat, 23 May 2026 04:02:44 +0000
Message-ID: <523149.r4349733970@nixpkgs.nixlore.dev>
In-Reply-To: <523149@nixpkgs.nixlore.dev>
References: <523149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523149#pullrequestreview-4349733970
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `nginxMainline` and `nginxMainline.tests` on x86_64-linux. Everything looks good. Also tested the PoCs from https://github.com/nginx/nginx/commit/ca4f92a27464ae6c2082245e4f67048c633aa032 under valgrind, and issues are reported before this change and not after.

This fixes [CVE-2026-9256](https://www.cve.org/CVERecord?id=CVE-2026-9256) (advisory: https://my.f5.com/manage/s/article/K000161377).

(Also, review-requesting the other maintainers because I don't know why CI didn't do that.)

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
