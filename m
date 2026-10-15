From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seowebchecker: init at 1.0.1
Date: Thu, 15 Oct 2026 20:26:50 +0000
Message-ID: <567907.c6201586345@nixpkgs.nixlore.dev>
In-Reply-To: <567907@nixpkgs.nixlore.dev>
References: <567907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567907#issuecomment-6201586345
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other non-template note -- your repo have `flake.nix`, but not a `flake.lock`. In an ecosystem designed around the principle of absolute reproducibility, that's defeating much of the purpose! Consider adding one so that it caching is better and users can have assurance that everything works at your tested locks.
