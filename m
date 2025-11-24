From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.2.6 -> 25.3.0
Date: Mon, 24 Nov 2025 10:57:49 +0000
Message-ID: <461866.c3570147672@nixpkgs.nixlore.dev>
In-Reply-To: <461866@nixpkgs.nixlore.dev>
References: <461866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461866#issuecomment-3570147672
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just reverting that commit without context is extremely unlikely to work.

Why is that? The merge request makes it sound like a performance improvement / fix. Reverting to the old behavior of re-adding refcounting to those buffers until someone can re-do the change properly would make a lot of sense to me (except of course it doesn't cleanly revert, because 2 months of development happened since this wide-ranging change).
