From: "yjymosheng" <yjymosheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocs: add missing qtscxml dependency
Date: Fri, 04 Dec 2026 08:22:36 +0000
Message-ID: <597403.c7405852410@nixpkgs.nixlore.dev>
In-Reply-To: <597403@nixpkgs.nixlore.dev>
References: <597403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597403#issuecomment-7405852410
X-GitHub-Login: yjymosheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way ,  so to speak, tracing it back—uh—the issues exposed by adding this dependency, I think, are more serious: its `icon` can’t be displayed properly. Uh, because of some mechanism in src, this might be an upstream issue, but I don’t know whether I should submit it upstream or make a patch fix here.
