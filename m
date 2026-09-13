From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sun, 13 Sep 2026 09:40:15 +0000
Message-ID: <547702.c5652496867@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#issuecomment-5652496867
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the only new failures should be python314Packages.sendspin/python313Packages.sendspin. As upstream hasn't updated its version of aiosendspin yet, we can just leave it as is.

I'll deploy these changes to my real installation and test it that way! :D
