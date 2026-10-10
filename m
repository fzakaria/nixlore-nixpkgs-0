From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moraine: init at 0.2.2
Date: Sat, 10 Oct 2026 20:25:35 +0000
Message-ID: <545756.c6101831555@nixpkgs.nixlore.dev>
In-Reply-To: <545756@nixpkgs.nixlore.dev>
References: <545756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545756#issuecomment-6101831555
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other non-template note: your repo has a flake.nix, but no flake.lock. In an ecosystem focused around the principle of reproducibility, that's kind of sacrilege :). Consider adding one so Nix users can have improved caching and assurance the package will work when using the revision you pin.
