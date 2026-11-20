From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: patch CVE-2026-130156 and GHSA-cf4p-fcvr-78pp
Date: Fri, 20 Nov 2026 10:57:32 +0000
Message-ID: <590743.r5991553587@nixpkgs.nixlore.dev>
In-Reply-To: <590743@nixpkgs.nixlore.dev>
References: <590743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590743#pullrequestreview-5991553587
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing this, I hadn't gotten around to it 😅 

Went through all the patches and it LGTM

As for the aarch64-linux build failure, it seems to be caused by github as mentioned. I'm going to try again myself to see if it succeeds, but regardless I think we should merge: it's python, afaik there's no reason it would fail in aarch64 and not in x86_64 after changing some python files

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
