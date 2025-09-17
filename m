From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 12:08:38 +0000
Message-ID: <443679.c3302687399@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#issuecomment-3302687399
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to run this change through a security audit tool like [bundler-audit](https://github.com/rubysec/bundler-audit).

Update: Wrote a [wrapper](https://github.com/NixOS/nixpkgs/pull/443737) which checks for vulnerabilities.
