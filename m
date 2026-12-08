From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Firefox: 161.0.1 -> 162.0; nss_latest: 3.133 -> 3.134
Date: Tue, 08 Dec 2026 23:51:05 +0000
Message-ID: <599384.c7535091168@nixpkgs.nixlore.dev>
In-Reply-To: <599384@nixpkgs.nixlore.dev>
References: <599384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599384#issuecomment-7535091168
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build recipe wants to move $out/public to $out/include, but there is no $out/public anymore. Didn't want to let that stop me from updating. Firefox generally lacks behind in NSS adoption, and we're generally foo fast. See https://kuix.de/mozilla/versions/.
