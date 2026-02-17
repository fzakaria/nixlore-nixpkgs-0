From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: fix runtime smartctl lookup
Date: Tue, 17 Feb 2026 11:45:33 +0000
Message-ID: <491101.c3914262333@nixpkgs.nixlore.dev>
In-Reply-To: <491101@nixpkgs.nixlore.dev>
References: <491101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491101#issuecomment-3914262333
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh interesting, hmm. We can almost certainly remove the old PATH prefixing, since it didn't help to begin with. At a glance the diff seems sensible otherwise, I'm on my phone though so I can't try anything rn.
