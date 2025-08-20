From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libx11: don't propagate libxcb, fix all packages i could find that need it
Date: Wed, 20 Aug 2025 09:27:31 +0000
Message-ID: <433420.c3205123391@nixpkgs.nixlore.dev>
In-Reply-To: <433420@nixpkgs.nixlore.dev>
References: <433420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433420#issuecomment-3205123391
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you move the unpropagation commit to the end, so we don't end up with broken packages in intermediate states?
