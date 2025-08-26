From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygls: pin at 1.3.1, init at 2.0.0a1
Date: Tue, 26 Aug 2025 22:26:54 +0000
Message-ID: <436449.c3225924563@nixpkgs.nixlore.dev>
In-Reply-To: <436449@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449#issuecomment-3225924563
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry! I misinterpreted the changes, based on the failures from nixpkgs-review I thought this changed pygls to use 2.0.0 by default.

I still think we should hold off splitting pygls until a full release is available. I also think it makes sense to have a completely seperate derivation for the older version of lsprotocol instead of overriding attributes, in case future updates cause incompatibilities. I've opened another PR here that does that: #437306.
