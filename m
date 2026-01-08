From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] fosrl-pangolin: 1.10.3 -> 1.13.1
Date: Thu, 08 Jan 2026 20:23:49 +0000
Message-ID: <476130.c3725627622@nixpkgs.nixlore.dev>
In-Reply-To: <476130@nixpkgs.nixlore.dev>
References: <476130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476130#issuecomment-3725627622
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I'm aware, we still don't have clear guidelines as to when to break ABI compatibility on stable.

The ideal scenario here is for upstream to backport the Next.JS fix to 1.10. Failing that, we can backport it ourselves, but currently we don't have enough maintainer capacity to do that. Failing that, we can mark the package as insecure and render it unusable on stable, which is what we've done.

PRs welcome. If you'd like to see Pangolin on stable, please backport the CVE update and open a PR against `release-25.11`.
