From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 06:28:49 +0000
Message-ID: <429273.c3130874299@nixpkgs.nixlore.dev>
In-Reply-To: <429273@nixpkgs.nixlore.dev>
References: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273#issuecomment-3130874299
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ight, a couple of tips:
- don't blindly reindent the file — indent rules in Vim and Emacs slightly differ from those imposed by Nixfmt. see the `Lint / treefmt` CI job output on how to format the file
- (a bit outdated, but you already got it right) new content is added to `master` (if it causes mass rebuilds, then to `staging`), and `release-XX.YY` is for backports
