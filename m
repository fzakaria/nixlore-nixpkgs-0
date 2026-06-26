From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 04:20:19 +0000
Message-ID: <534826.c4806321314@nixpkgs.nixlore.dev>
In-Reply-To: <534826@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#issuecomment-4806321314
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not super familar with the java ecosystem so forgive me if I misinterpret. Is your reasoning for re-adding this after #356730 that the upstream package now supports java 21? I do wonder if we should use the same name as that original package.

Yes, exactly. Dependencies were renewed, so now it builds in Nixpkgs again.

About using the original name -- I think **bisq1** is better, because when the original name was chosen, Bisq 2 did not exist yet. Now that Bisq 2 exists and is already in Nixpkgs as "bisq2", bisq1 seems most appropriate. "Bisq v1" is also how the Bisq organization refers to it, such as in their recent blog post: https://bisq.network/blog/security-incident-post-mortem/
