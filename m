From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spec-kit: init at 0.0.86
Date: Thu, 13 Nov 2025 03:48:01 +0000
Message-ID: <460846.c3525142175@nixpkgs.nixlore.dev>
In-Reply-To: <460846@nixpkgs.nixlore.dev>
References: <460846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460846#issuecomment-3525142175
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. please pay attention to the checks and missing syntax
2. you still haven't replaced all instances of python3.pkgs
3. you brought in a foreign commit, remove it with `git rebase -i` and rebase only into master in the future
