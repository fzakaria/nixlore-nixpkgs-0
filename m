From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zookeeper: replace outdated log4j with logback.xml
Date: Sun, 17 Aug 2025 21:22:02 +0000
Message-ID: <434309.c3194659668@nixpkgs.nixlore.dev>
In-Reply-To: <434309@nixpkgs.nixlore.dev>
References: <434309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434309#issuecomment-3194659668
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello and cheers.

I updated the git commit.

I do have some concern, I repurposed the old zookeeper.logging, which was a log4j config. for users updating it might not work as they intended, should we use a new nixos option name instead, any proposals?

Who are the maintainers of this service?
