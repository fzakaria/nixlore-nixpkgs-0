From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 18:11:31 +0000
Message-ID: <444420.c3315149056@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315149056
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the specific case discussed in this issue, which is pinned versions as arguments, I don't think these should be considered breaking for stable either.

Okay yeah you're right, because this circles back to the argument of what we should honour as "official interfaces" for overrides, and that's bogging down this specific issue from moving forward. Deciding the line can't be done in this PR, it's gotta be discussed elsewhere.
