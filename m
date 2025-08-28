From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: disable vulnerable Qt5 webengine by default, add Qt6 support, clean, adopt
Date: Thu, 28 Aug 2025 09:14:14 +0000
Message-ID: <437521.c3232645658@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521#issuecomment-3232645658
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am considering to do this in several steps:
1. add Qt6 opt-in here
2. add Qt6 opt-in in all its reverse dependencies (eg. https://github.com/NixOS/nixpkgs/pull/437594, which is a dependency of one reverse-dependency…), or document when it is not feasible
3. switch default to Qt6
4. drop Qt5 where possible
