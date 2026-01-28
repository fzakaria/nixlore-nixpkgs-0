From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix cross build
Date: Wed, 28 Jan 2026 22:58:07 +0000
Message-ID: <484078.c3814354615@nixpkgs.nixlore.dev>
In-Reply-To: <484078@nixpkgs.nixlore.dev>
References: <484078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484078#issuecomment-3814354615
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais What do you think about this in its current state conditional on isClang? I think this is fine. It's not possible to apply this as an overlay at the moment, because it needs to be directly inserted at this stage.
