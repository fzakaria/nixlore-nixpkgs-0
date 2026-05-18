From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth: broken by unrelated commit
Date: Mon, 18 May 2026 17:57:03 +0000
Message-ID: <521528.c4480390621@nixpkgs.nixlore.dev>
In-Reply-To: <521528@nixpkgs.nixlore.dev>
References: <521528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521528#issuecomment-4480390621
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing what may be similar problems, and have `git bisect`ed it to being introduced #520123. I'm currently seeing if a more recent kernel update resolves the problem again.

How did you get to the dwproton change you've highlighted as the source of your problems?
