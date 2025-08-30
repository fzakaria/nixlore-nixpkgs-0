From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix meta shadowing
Date: Sat, 30 Aug 2025 20:11:38 +0000
Message-ID: <438707.c3239518609@nixpkgs.nixlore.dev>
In-Reply-To: <438707@nixpkgs.nixlore.dev>
References: <438707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438707#issuecomment-3239518609
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was worried about that too, at first. But our new plugin additions from `generated.nix` will always have a `meta` of some kind, specifically because of that `hydraPlatforms` meta.
