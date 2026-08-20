From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij-unwrapped: make web server optional
Date: Thu, 20 Aug 2026 11:08:29 +0000
Message-ID: <552794.c5355048962@nixpkgs.nixlore.dev>
In-Reply-To: <552794@nixpkgs.nixlore.dev>
References: <552794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552794#issuecomment-5355048962
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably consider setting `buildNoDefaultFeatures` for this package and listing the features we want, since this method of modifying the list of features is becoming a bit ugly.
I don't think this needs to happen in this PR though, just mentioning it in case someone feels like making a follow-up.
