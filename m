From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] maintainers: azey7f -> maevii
Date: Tue, 13 Jan 2026 13:10:25 +0000
Message-ID: <479628.c3744265734@nixpkgs.nixlore.dev>
In-Reply-To: <479628@nixpkgs.nixlore.dev>
References: <479628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479628#issuecomment-3744265734
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I think it is actually correct, the diff is because #469981 and #465420 haven't been backported (yet). Could we merge this now and backport #465420 later, or should the two PRs be backported first so this can be cherry-picked cleanly?
