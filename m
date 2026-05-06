From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky test017-syncreplication-refresh
Date: Wed, 06 May 2026 06:58:04 +0000
Message-ID: <516445.c4385788718@nixpkgs.nixlore.dev>
In-Reply-To: <516445@nixpkgs.nixlore.dev>
References: <516445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516445#issuecomment-4385788718
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing with timeouts, especially with always-performed sleeps, is not really «fixing the tests», though. (And I think the linked PR does not in fact reliably fix the issue)
