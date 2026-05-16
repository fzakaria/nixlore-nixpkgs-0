From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Sat, 16 May 2026 07:40:24 +0000
Message-ID: <519959.c4466207792@nixpkgs.nixlore.dev>
In-Reply-To: <519959@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#issuecomment-4466207792
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see the point of initialising a package to immediatly put it as broken. Especially when we are during ZHF.

Why not just remove the broken platforms and just add them later when it will work?
