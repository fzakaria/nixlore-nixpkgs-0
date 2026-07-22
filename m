From: "wolffcatskyy" <wolffcatskyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Wed, 22 Jul 2026 19:57:14 +0000
Message-ID: <486054.c5050819955@nixpkgs.nixlore.dev>
In-Reply-To: <486054@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#issuecomment-5050819955
X-GitHub-Login: wolffcatskyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gaelj — thanks for packaging this! The meta block correctly points src / homepage / changelog at the upstream repo (github.com/wolffcatskyy/crowdsec-blocklist-import), which is great.

One small attribution ask: nixpkgs supports a meta.authors field (list of strings) for the upstream author, separate from meta.maintainers (which is correctly you + tornax for the packaging). Could you add:

  authors = [ "wolffcatskyy" ];

under meta? That makes the original author explicit in the package without changing the maintainers field. Thanks!
