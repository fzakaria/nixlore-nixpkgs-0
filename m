From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: /run/user/1000/emacs owned by root:
Date: Fri, 05 Sep 2025 13:47:30 +0000
Message-ID: <439877.c3258416607@nixpkgs.nixlore.dev>
In-Reply-To: <439877@nixpkgs.nixlore.dev>
References: <439877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439877#issuecomment-3258416607
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your report!

`tramp` works well in this case.  A **complete** root env may also work.

I do not think it is something wrong of Nixpkgs causing this issue or there is something actionable in Nixpkgs to fix it.  So I am closing this.  Free feel to re-open it  if you need.
