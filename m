From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: fix build by fetching pie fix commit
Date: Sat, 13 Dec 2025 03:50:55 +0000
Message-ID: <448220.c3648880300@nixpkgs.nixlore.dev>
In-Reply-To: <448220@nixpkgs.nixlore.dev>
References: <448220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448220#issuecomment-3648880300
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out this patch did *not* land in 15, and the same breakage on [can be reproduced](https://gist.githubusercontent.com/dramforever/da232e8fd9b7741cf2d1db2e7a6e7350/raw/9ee0729daa829a6066fd858c639052db23b143f1/log.txt) on staging with gcc 15.2.0.  I think maybe we pick this into the "normal" gcc on staging?

*Probably* not needed for 25.11?
