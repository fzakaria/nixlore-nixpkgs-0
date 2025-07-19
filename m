From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.8.1 -> 6.8.2
Date: Sat, 19 Jul 2025 04:57:11 +0000
Message-ID: <426399.r3035145993@nixpkgs.nixlore.dev>
In-Reply-To: <426399@nixpkgs.nixlore.dev>
References: <426399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426399#pullrequestreview-3035145993
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To test this, I installed 6.8.1 as a service and set up a user.

Then I upgraded to 6.8.2, migrated my database, edited an existing post, created a new post, viewed my posts.

Seems like the basics are working as expected. LGTM

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
