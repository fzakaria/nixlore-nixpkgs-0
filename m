From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-chess: init at 1.2
Date: Thu, 08 Jan 2026 08:56:07 +0000
Message-ID: <477932.c3722867741@nixpkgs.nixlore.dev>
In-Reply-To: <477932@nixpkgs.nixlore.dev>
References: <477932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477932#issuecomment-3722867741
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're packaging a lot of terminal games, which is great, but will you maintain them? For example, this package has not been updated for more than 10 years. You may need to repair some things intermittently during subsequent GCC updates, otherwise it will break. I also doubt that many people are actually interested in playing them.

In addition, we actually do not have such a need to fill a certain list. Such a request belongs to a package request, and we decided to abandon it after a certain point, because if you don't use it yourself, a package that is just added to satisfy a certain list will not be actively maintained, and it may not be used by many people. We are not a software heritage or a museum. We have been moving forward quickly, and packages and upstreams that cannot keep up with our pace (arguably, we are not fastest) will be abandoned.

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
