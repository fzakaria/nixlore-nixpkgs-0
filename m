From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdePackages: Gear 25.08.1 -> 25.08.2
Date: Sun, 11 Jan 2026 17:52:25 +0000
Message-ID: <450440.c3735183709@nixpkgs.nixlore.dev>
In-Reply-To: <450440@nixpkgs.nixlore.dev>
References: <450440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450440#issuecomment-3735183709
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to fix that, and I have no idea about camke... But gear is not buildable anyway since it depends on insecure and broken packages. If this change was used to fix gear I thought we can simply revert this? And if any packages depend on libphonenumber they can add boost to buildInputs.
