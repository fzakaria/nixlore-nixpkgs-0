From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_*: add additional CVEs to vulnerable versions
Date: Sat, 11 Jul 2026 20:48:45 +0000
Message-ID: <540440.c4948710269@nixpkgs.nixlore.dev>
In-Reply-To: <540440@nixpkgs.nixlore.dev>
References: <540440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540440#issuecomment-4948710269
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both solutions are bad, but if I'd have to choose I'd break a few out-of-tree packages (in nixpkgs we broke like 4 out of ~100 then after a rebase only 2 out of ~100) rather than give an insecure warning to thousands of users.

But I'm asking again: does it really need to be marked insecure on stable? It's a build dependency, are users of packages actually affected?
If we'd treat these CVE reports for other packages the same way (e.g. marking GCC vulnerable when a new CVE is found, which is only fixed after weeks in staging), then to realisticly use nixpkgs you'd have to dismiss many of these warnings as a user.
