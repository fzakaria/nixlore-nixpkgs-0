From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Sun, 22 Mar 2026 19:02:11 +0000
Message-ID: <501711.c4106793847@nixpkgs.nixlore.dev>
In-Reply-To: <501711@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#issuecomment-4106793847
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgot another thing: since you're adding a package to a scope, use its full attrpath (`python3Packages.gephipy`) in the commit (and PR) title, so that CI knows what to check for
