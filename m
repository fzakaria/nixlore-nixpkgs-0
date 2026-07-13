From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 13 Jul 2026 15:41:00 +0000
Message-ID: <490985.c4959757804@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4959757804
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems unnecessarily complicated for this particular case. The option would only be there to consolidate assertion logic, the actual implementation is already handled by option defaults.

I need to give the whole idea some more thought in any case, I'm not necessarily convinced that would be the right approach. For now I would just consider it a suggestion.
