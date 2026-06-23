From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rush-lyrics: init at 6.5.1
Date: Tue, 23 Jun 2026 17:07:50 +0000
Message-ID: <531990.c4781622910@nixpkgs.nixlore.dev>
In-Reply-To: <531990@nixpkgs.nixlore.dev>
References: <531990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531990#issuecomment-4781622910
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `__structuredAttrs = true` is enabled, the dependency fetcher fails. To fix this, I added a workaround to disable `__structuredAttrs` specifically for `gradle.fetchDeps`.

#532975 fixes this.
