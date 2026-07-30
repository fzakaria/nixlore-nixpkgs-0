From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Thu, 30 Jul 2026 19:40:27 +0000
Message-ID: <531390.c5135469141@nixpkgs.nixlore.dev>
In-Reply-To: <531390@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#issuecomment-5135469141
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you're using the master branch as your source branch. You could try running `git fetch`, `git rebase origin/master` (assuming your default remote is named `origin`), fix conflicts accordingly (should only need some shuffling of release notes), and then `git push --force-with-lease` the fixed commits back to github.
