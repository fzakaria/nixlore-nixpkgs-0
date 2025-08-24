From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/generic: Test that ikconfig == configfile
Date: Sun, 24 Aug 2025 11:12:24 +0000
Message-ID: <436442.c3218026007@nixpkgs.nixlore.dev>
In-Reply-To: <436442@nixpkgs.nixlore.dev>
References: <436442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436442#issuecomment-3218026007
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you don't `make oldconfig`, `make` runs it for you (actually `syncconfig` which is "Similar to oldconfig but generates configuration in include/{generated/,config/}")
