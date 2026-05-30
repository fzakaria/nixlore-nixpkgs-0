From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fuse: drop
Date: Sat, 30 May 2026 00:25:26 +0000
Message-ID: <525781.c4580876897@nixpkgs.nixlore.dev>
In-Reply-To: <525781@nixpkgs.nixlore.dev>
References: <525781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525781#issuecomment-4580876897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj The removal of fuse-python affects the bup package. The fuse-python upstream has not updated to fuse 3 yet and we are yanking fuse 2 in 26.11.
