From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotmatch: init at 0.2.2
Date: Mon, 07 Dec 2026 13:14:13 +0000
Message-ID: <555413.c7483159891@nixpkgs.nixlore.dev>
In-Reply-To: <555413@nixpkgs.nixlore.dev>
References: <555413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555413#issuecomment-7483159891
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the merge failed due to this warning ([failing job](https://github.com/NixOS/nixpkgs/actions/runs/47825132191/job/146649453315)):

> evaluation warning: Explicitly setting `__structuredAttrs = true;` for Python package dotmatch-0.2.2 is redundant

@dnncha If you try remove that line (and ping me in a message) I'll try merging again.
