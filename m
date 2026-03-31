From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Tue, 31 Mar 2026 14:31:44 +0000
Message-ID: <504471.c4163089662@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4163089662
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see much use for WolfSSL. The reasons to drop it outweight the reasons to keep it around. This isn't just about its license, it is about the sudden change of it as part of a vulnerability patch.

It seems like there are enough alternatives for the cases where WolfSSL might have made sense, so I see dropping it as a net gain
