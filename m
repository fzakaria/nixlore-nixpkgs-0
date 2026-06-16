From: "jamesarch" <jamesarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo-rs: init at 0.1.9
Date: Tue, 16 Jun 2026 02:20:17 +0000
Message-ID: <531948.c4714246301@nixpkgs.nixlore.dev>
In-Reply-To: <531948@nixpkgs.nixlore.dev>
References: <531948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531948#issuecomment-4714246301
X-GitHub-Login: jamesarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the warm welcome and the review! That's a fair point — the project is still young and doesn't yet have the track record nixpkgs expects for inclusion. I'd rather not push something premature, so I'll go the flake route for now and revisit nixpkgs once it has more real-world usage.

I've added a `flake.nix` to the upstream repo, so it's installable via `nix run github:jamesarch/createrepo_rs`. Closing this PR — thanks again for the guidance, and noted on the AI policy.
