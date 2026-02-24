From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkNodeModulesHook: respect NODE_PATH
Date: Tue, 24 Feb 2026 07:43:07 +0000
Message-ID: <493427.c3949820198@nixpkgs.nixlore.dev>
In-Reply-To: <493427@nixpkgs.nixlore.dev>
References: <493427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493427#issuecomment-3949820198
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get an application running without touching its source code directory (in order to compare the same code running with different data states and/or dependency sets). All the tooling involved seems to respect NODE_PATH for this, except linkModulesHook :)
