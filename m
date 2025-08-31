From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: rewrite and cleanup
Date: Sun, 31 Aug 2025 12:24:00 +0000
Message-ID: <438851.c3240107960@nixpkgs.nixlore.dev>
In-Reply-To: <438851@nixpkgs.nixlore.dev>
References: <438851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438851#issuecomment-3240107960
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh... There is WAY too much going on here, some of which dangerous to things like cross compilation compatibility or actually losing existing features. I understand this is a rewrite, and some of the cleanup is long overdue, but as it stands this is not really acceptable. And for a rewrite, a lot is still 1:1 the same. In which case, splitting changes into different commits that have atomic changes that can be reviewed individually would be good.
