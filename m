From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: 0.9.0 -> 1.0.0
Date: Fri, 13 Nov 2026 14:28:55 +0000
Message-ID: <587662.c6855853232@nixpkgs.nixlore.dev>
In-Reply-To: <587662@nixpkgs.nixlore.dev>
References: <587662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587662#issuecomment-6855853232
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also looked into adding `passthru.tests` for the tests that need Torch, but I'd rather exclude them from this update-only PR, maybe send a separate PR to add those.
