From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Mon, 13 Jul 2026 07:32:30 +0000
Message-ID: <541081.c4955524624@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#issuecomment-4955524624
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see your point but I can't quite follow how this would change anything about that situation. It's already perfectly possible to just use `builtins.createTormentNexus` that exists in some cursed version of nix. Anything that would catch this case would also catch the case with `s/builtins/lib/`.
