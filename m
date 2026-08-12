From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-nettool: drop
Date: Wed, 12 Aug 2026 07:49:34 +0000
Message-ID: <551530.r4914176956@nixpkgs.nixlore.dev>
In-Reply-To: <551530@nixpkgs.nixlore.dev>
References: <551530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551530#pullrequestreview-4914176956
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For me it comes down to three questions:
- How many other packages does this drop potentially affect?
- How likely is it that anybody still uses this package and really needs it?
- How easy would it be to restore this package if somebody does report needing it?

Since the answer to these questions is 0/not very/easy I'm also personally not against just dropping it. It's easier for us to do and keep track of anyway.

For the second question it would also be pretty simple for anybody that still needs it to just add it to their local config directly.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
