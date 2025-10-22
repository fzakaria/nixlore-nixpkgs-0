From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no by-name overwrites
Date: Wed, 22 Oct 2025 13:21:10 +0000
Message-ID: <454525.c3432341748@nixpkgs.nixlore.dev>
In-Reply-To: <454525@nixpkgs.nixlore.dev>
References: <454525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454525#issuecomment-3432341748
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got into more trouble with this than I expected.

I tried to make this show the `meta.position` of the two cases, but ran into infinite recursion. Sad.
