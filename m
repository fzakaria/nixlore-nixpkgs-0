From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: migrate to by-name, switch to finalAttrs
Date: Thu, 16 Apr 2026 10:28:25 +0000
Message-ID: <481675.c4259302114@nixpkgs.nixlore.dev>
In-Reply-To: <481675@nixpkgs.nixlore.dev>
References: <481675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481675#issuecomment-4259302114
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My config contains `gnuplot_qt.override { withCaca = true; }` which is now failing due to this PR. Is this expected? Of course, I can easily fix that by using `gnuplot.override { withCaca = true; withQt = true; }`, but I wonder whether there is a way to prevent this breakage in the future.
