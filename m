From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.14.0 -> 0.14.1
Date: Wed, 03 Dec 2025 18:26:45 +0000
Message-ID: <467536.c3608230450@nixpkgs.nixlore.dev>
In-Reply-To: <467536@nixpkgs.nixlore.dev>
References: <467536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467536#issuecomment-3608230450
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that test is badly written and doesn't work in the release mode or something. I would just skip it for now.
Something like `echo issue-7257-break-tags-show-par-none >> ./tests/skip.txt` should work I think.
