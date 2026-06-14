From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.93rel2 -> 2.93
Date: Sun, 14 Jun 2026 01:46:42 +0000
Message-ID: <528905.c4700375994@nixpkgs.nixlore.dev>
In-Reply-To: <528905@nixpkgs.nixlore.dev>
References: <528905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528905#issuecomment-4700375994
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got some time to test this. I overlay'ed this on my system, with the addition of removing the patch (the patch no longer apply, which is why `@bjornfor` wasn't able to build this PR; see my previous comment). It looks good to me, and to my knowledge there isn't anything outstanding in this release.

I can also confirm that it fixes https://github.com/NixOS/nixpkgs/issues/525573.
