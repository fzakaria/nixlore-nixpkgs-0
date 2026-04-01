From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_u2f: fix usage with polkit 127
Date: Wed, 01 Apr 2026 20:55:29 +0000
Message-ID: <486044.c4172914536@nixpkgs.nixlore.dev>
In-Reply-To: <486044@nixpkgs.nixlore.dev>
References: <486044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486044#issuecomment-4172914536
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look and found `libu2f-emu` which [when packaged](https://github.com/NixOS/nixpkgs/pull/505812) allowed me to write a test for this case and for u2f in general. Mind reviewing that?
