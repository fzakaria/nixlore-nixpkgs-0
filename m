From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: unify public attribute set and ast
Date: Fri, 16 Jan 2026 14:39:14 +0000
Message-ID: <478113.r3671183787@nixpkgs.nixlore.dev>
In-Reply-To: <478113@nixpkgs.nixlore.dev>
References: <478113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478113#pullrequestreview-3671183787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> This does make it impossible to have an internal helper function, which could be annoying.

I was wrong. public -> private -> public can still be done where private -> public uses `lib.<public function>`.

Reviewed-by: roberth <roberth@users.noreply.github.com>
