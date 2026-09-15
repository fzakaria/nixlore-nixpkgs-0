From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Tue, 15 Sep 2026 21:18:39 +0000
Message-ID: <526756.c5688231656@nixpkgs.nixlore.dev>
In-Reply-To: <526756@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#issuecomment-5688231656
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pjones I got tired of updating the url by hand, so I wrote an update script for this.
This now also only uses a wayback machine url in the derivation, so it should avoid breakages due them updating the files without changing urls in the future.
