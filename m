From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grayjay: unvendor and aarch64 support; curl-impersonate[Full]: add support for optional features/init
Date: Sun, 26 Jul 2026 01:01:36 +0000
Message-ID: <545422.c5081308425@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422#issuecomment-5081308425
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlikely to fix the build issue there, this intentionally doesn't touch CEF stuff, also it only unvendors after the fact. I am looking into the feasibility of unvendoring CEF in a follow-up, which might be able to unblock it. It'd need changes to the update script though since CEF isn't ABI-stable.
