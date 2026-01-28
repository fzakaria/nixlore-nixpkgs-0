From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost187 -> boost189
Date: Wed, 28 Jan 2026 21:48:49 +0000
Message-ID: <460515.c3814105342@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515#issuecomment-3814105342
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nixpkgs-review pr 460515 --no-shell $(rg boost, pkgs/by-name/ -l | awk -F / '{ print $4 }' | shuf | head -20 | sed 's/^/-p /') --no-shell`. Let's see what shakes out.
