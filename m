From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.21.5b -> 0.22.0
Date: Tue, 03 Mar 2026 19:12:16 +0000
Message-ID: <483482.r3884554974@nixpkgs.nixlore.dev>
In-Reply-To: <483482@nixpkgs.nixlore.dev>
References: <483482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483482#pullrequestreview-3884554974
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test probably failed due to `imagemagick` not being compatible with the new release (ImageMagick/ImageMagick#8524). Update for this was in #482404.

On my `x86_64-linux` system both libraw and tests build when rebasing to latest staging.

Reviewed-by: PhiliPdB <PhiliPdB@users.noreply.github.com>
