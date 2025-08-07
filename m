From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langgraph-runtime-inmem: init at 0.6.8
Date: Thu, 07 Aug 2025 09:06:23 +0000
Message-ID: <431562.c3163216087@nixpkgs.nixlore.dev>
In-Reply-To: <431562@nixpkgs.nixlore.dev>
References: <431562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431562#issuecomment-3163216087
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @leona-ya I have a question re: `pythonRelaxDeps`. I noticed you merged #402181 which applied `pythonRelaxDeps` to unbreak multiple packages. Is that strongly preferred over `substituteInPlace` to fix an overly restrictive requirement? (In this case, the required minimum version is one point higher than our available version but there are no significant differences between them. So I'm using a temporary substitution.)

I would say that `pythonRelaxDeps` is used whenever relaxing a version constraint is necessary. That's my observation. Maybe someone will disagree.
