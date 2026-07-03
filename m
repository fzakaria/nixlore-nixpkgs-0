From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix forceSSL sending text/html Content-Type on redirect
Date: Fri, 03 Jul 2026 15:38:12 +0000
Message-ID: <508411.r4626878974@nixpkgs.nixlore.dev>
In-Reply-To: <508411@nixpkgs.nixlore.dev>
References: <508411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508411#pullrequestreview-4626878974
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you elaborate when that's an actual problem though?

Like, once you're redirected you get the correct Content-Type and that's the one I'd expect HTTP clients to respect in the first place.
