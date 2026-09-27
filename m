From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] fromager: temporarily serialize tests
Date: Sun, 27 Sep 2026 22:08:43 +0000
Message-ID: <567668.c5860282109@nixpkgs.nixlore.dev>
In-Reply-To: <567668@nixpkgs.nixlore.dev>
References: <567668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567668#issuecomment-5860282109
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped `pytestFlags = [ "--numprocesses=0" ];` because this branch doesn't use `pytest-xdist`.
