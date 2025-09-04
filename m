From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Thu, 04 Sep 2025 14:41:58 +0000
Message-ID: <439791.c3254066535@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3254066535
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you should look into the build support for coq to see what has to be done (a `git grep mlPlugin` should point you to the right file).
