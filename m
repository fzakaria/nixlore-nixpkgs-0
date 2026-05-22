From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 22 May 2026 06:32:33 +0000
Message-ID: <503858.c4515819167@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4515819167
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ibizaman have you tested with dots in attribute names? I see [4df4d2a](https://github.com/NixOS/nixpkgs/commit/4df4d2a8eac999e47f973911857b9756281f8273) in the history which explicitly adds this case. It could be good to add a test exercising it and check that it hasn't changed behaviour before/after your change.

Good spelunking there @ambroisie. I added tests for it and it works.
