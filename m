From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: simplify postgresqlWithPackages function
Date: Thu, 16 Apr 2026 16:22:50 +0000
Message-ID: <509892.c4261658864@nixpkgs.nixlore.dev>
In-Reply-To: <509892@nixpkgs.nixlore.dev>
References: <509892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509892#issuecomment-4261658864
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not look into the head of every maintainer and know about possible future plans that they have. This PR improves the structure of the code that is on current master. Your future plans should not keep us from improving the current code that we have today. Outsourcing `postgresqlWithPackages` to a new file in the future is not made significantly harder through this change.

Offtopic: I actually think the `postgresqlWithPackages` function should not exist at all. It could be replaced with an `override`. We do not need to build our own recursing mechanism if `override` already provides that for us.
