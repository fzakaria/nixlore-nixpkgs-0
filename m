From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove lib.warnIf from most critical functions
Date: Thu, 28 May 2026 08:40:53 +0000
Message-ID: <524541.r4379320212@nixpkgs.nixlore.dev>
In-Reply-To: <524541@nixpkgs.nixlore.dev>
References: <524541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524541#pullrequestreview-4379320212
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Side thought: you've landed **a lot** of small but high-impact performance improvements by now. :rocket: 
Would you be up for writing a performance cheatsheet in doc/? People tend to cargo-cult existing patterns for consistency, even when those patterns are bad for performance

Having a reference could help break these cycles, deeply anchor your improvements and spread the word.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
