From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Mon, 02 Nov 2026 22:43:35 +0000
Message-ID: <582387.c6590365572@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6590365572
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

side-note: I'm finding that such inlining, specializations and micro-optimizations might be better in Nixpkgs than trying to shoe-horn them into generic Nix evaluator. But it also makes Nixpkgs more unwieldy and complicated.
