From: "IntangibleW" <IntangibleW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qq: Can't login after in-application update
Date: Wed, 03 Dec 2025 16:09:46 +0000
Message-ID: <467454.c3607617813@nixpkgs.nixlore.dev>
In-Reply-To: <467454@nixpkgs.nixlore.dev>
References: <467454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467454#issuecomment-3607617813
X-GitHub-Login: IntangibleW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try [#467475](https://github.com/NixOS/nixpkgs/pull/467475).

It worked.
Which is concerning, since we don't know when tecent will launch their next release.
If QQ triggered auto update again, the problem will recur.
And the only way to get rid of this is to disable auto update in application settings, but it will be difficult for these users who do their first login in the application because it is enable by default.
