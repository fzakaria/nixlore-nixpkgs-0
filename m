From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 13:28:55 +0000
Message-ID: <487497.c3860473611@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3860473611
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please don't add more global impurities: they make running a program built with a different Nixpkgs version (say, like testing a PR) unreliable and will fail completely on non-NixOS systems. Just take a look at how bad the situation with /run/opengl-driver is.
