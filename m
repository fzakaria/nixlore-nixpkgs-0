From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rimsort: fix desktop items, 1.0.30 -> 1.0.39, add auto update script
Date: Thu, 21 Aug 2025 21:53:02 +0000
Message-ID: <435600.c3212186827@nixpkgs.nixlore.dev>
In-Reply-To: <435600@nixpkgs.nixlore.dev>
References: <435600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435600#issuecomment-3212186827
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-update-script didn't work I assume?

Yes, because the src is inside a `let` block
