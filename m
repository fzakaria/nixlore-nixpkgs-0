From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardened: remove
Date: Wed, 25 Mar 2026 10:42:01 +0000
Message-ID: <502342.c4125485197@nixpkgs.nixlore.dev>
In-Reply-To: <502342@nixpkgs.nixlore.dev>
References: <502342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502342#issuecomment-4125485197
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script also currently wants to remove 6.12-hardened, because a new 6.12.x has just come out and it doesn't have a hardened release yet.  It's not clear what to do about that when I update the kernels — surely it's not right for the attribute to be removed any time the hardened releases are even a few hours behind.  The update script would need to be fixed for us to keep this.
