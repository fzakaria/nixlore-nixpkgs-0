From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Mon, 30 Nov 2026 10:25:57 +0000
Message-ID: <432526.c7275584958@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#issuecomment-7275584958
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed all the requested changes or explained why a given adjustment wasn't feasible. A nix package declaration can only surface or configure what the upstream package (here: sdformat) itself provides, so there are limits to what can be done here. Given that, I think this is in good shape to move forward.
