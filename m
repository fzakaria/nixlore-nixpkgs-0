From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.inkex: Skip .inx file related tests
Date: Sun, 12 Oct 2025 22:23:27 +0000
Message-ID: <450599.c3395420165@nixpkgs.nixlore.dev>
In-Reply-To: <450599@nixpkgs.nixlore.dev>
References: <450599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450599#issuecomment-3395420165
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell we can not build Inkscape at all on staging-next without this change. Inkscape with possibly slightly less features > no inkscape (especially for non-interactive use of inkscape as build dep in other packages).
