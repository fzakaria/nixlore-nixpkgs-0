From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 02 Aug 2025 20:23:51 +0000
Message-ID: <430267.c3146707804@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3146707804
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think this shouldn't be moved to nixpkgs until it's upstreamed into U-Boot proper. I agree with @K900 on no custom U-Boot sources, and shipping a slightly disfunctional variant and people don't know about is worse than not shipping any at all. This can live in nixos-apple-silicon for the time being, and we do this PR once everything has been upstreamed.
