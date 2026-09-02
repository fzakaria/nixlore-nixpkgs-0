From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs: improve withPackages test
Date: Wed, 02 Sep 2026 10:37:33 +0000
Message-ID: <558880.c5508246187@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880#issuecomment-5508246187
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a suggestion, I’d add a comment around the `(sleep-for 2.5)`, acknowledging its fragile nature, and maybe prompting future us to look for an alternative approach.

Good idea, added.

(BTW, `sleep-for` was introduced before this PR.)
