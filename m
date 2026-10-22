From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: remove EOL versions
Date: Thu, 22 Oct 2026 06:12:43 +0000
Message-ID: <575879.c6334095507@nixpkgs.nixlore.dev>
In-Reply-To: <575879@nixpkgs.nixlore.dev>
References: <575879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575879#issuecomment-6334095507
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I can see 1.11 didn't receive abovementioned patch bumping openssl and seems like it's finally going to be abandoned upstream, however 1.12 looks alive. Thus I'd drop 1.11 and keep 1.12. Alternatively we could add known vulnerabilities and don't drop anything.

BTW, I'm trying to make Julia use system's network stack but I guess it won't make it into 26.11

Update correction: 1.11 uses mdtls, however latest commits to corresponding release and backports branches are 2-3 months ago.
