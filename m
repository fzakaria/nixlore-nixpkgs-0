From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `optional cond [...]`
Date: Sat, 05 Sep 2026 10:59:23 +0000
Message-ID: <560097.c5551314398@nixpkgs.nixlore.dev>
In-Reply-To: <560097@nixpkgs.nixlore.dev>
References: <560097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560097#issuecomment-5551314398
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're not the first one to suggest optional is a foot gun that should be forbidden. :) I remember @emilazy was preaching the same. I think we could consider forcing more strict style in follow-ups, should be easy to do. But style enforcement may need more bike shedding than removal of clearly bad pattern like here.
