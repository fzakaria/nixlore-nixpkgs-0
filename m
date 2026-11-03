From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_auth_openidc: init at 2.4.20.4
Date: Tue, 03 Nov 2026 00:15:30 +0000
Message-ID: <538500.r5745281128@nixpkgs.nixlore.dev>
In-Reply-To: <538500@nixpkgs.nixlore.dev>
References: <538500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538500#pullrequestreview-5745281128
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this! I run mod_auth_openidc from a local recipe, so I built this head on x86_64-linux to compare. It builds; the main things I'd change before merge are the version (2.4.20.4 has security fixes) and the runtime closure. Keeping it in `apacheHttpdPackages` looks right to me.

I drafted this review with oh-my-pi (Claude Opus 5.5, GPT-6.1) and checked it before posting.
