From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Wed, 08 Oct 2025 21:32:27 +0000
Message-ID: <450065.c3383314691@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#issuecomment-3383314691
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already removing it from skytemple https://github.com/NixOS/nixpkgs/pull/449192
It didn't worked when I tried with 4.1, but I suspect it might instead be something wrong with how webkit communicate its framebuffer, but I don't really want to spend the time looking at the source of the problem for now (I haven't tried with 4.0. Webkit is a very optional dependancy)
