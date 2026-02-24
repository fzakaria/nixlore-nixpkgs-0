From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: remove nodemon patch
Date: Tue, 24 Feb 2026 00:38:55 +0000
Message-ID: <493091.c3948187491@nixpkgs.nixlore.dev>
In-Reply-To: <493091@nixpkgs.nixlore.dev>
References: <493091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493091#issuecomment-3948187491
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was working with upstream on hopefully getting an actual new release published. There was one more issue I was hoping to fix, a potentially serious memory safety bug; see [Wulf/nodehun#121 (comment)](https://github.com/Wulf/nodehun/pull/121#issuecomment-3685148908).
> 
> I guess we could land this in the meantime. If we're going to do that, I'd be more inclined to just pull the source from the latest commit on main ([Wulf/nodehun@35e8999](https://github.com/Wulf/nodehun/commit/35e899981390cff7a5b1c5420821639b5ab855a5)) rather than pull in random commits as patches. That would pick up another fix or two also.

Pulling in latest commit works, I just did this because it's simpler and doesn't require changing much since it's really just de-vendoring the existing patch. Up to you.
