From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: don't restartIfChanged
Date: Thu, 09 Jul 2026 00:59:24 +0000
Message-ID: <539755.r4658929838@nixpkgs.nixlore.dev>
In-Reply-To: <539755@nixpkgs.nixlore.dev>
References: <539755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539755#pullrequestreview-4658929838
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but I did not test it

s-t-c behavior change is from #507588

If you want to add a regression test, #333955 has an example of how to run `switch-to-configuration` in a NixOS test.  If not, let me know and I will merge it.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
