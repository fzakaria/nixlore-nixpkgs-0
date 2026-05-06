From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky syncreplication tests
Date: Wed, 06 May 2026 20:42:11 +0000
Message-ID: <515956.c4391980853@nixpkgs.nixlore.dev>
In-Reply-To: <515956@nixpkgs.nixlore.dev>
References: <515956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515956#issuecomment-4391980853
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce ambiguity:
* I am convinced that this is clearly the best of the three related PRs
* I have locally cherry-picked things to test, I am not the person to decide on pushing this directly to master during the release freeze
* I am considering merging this to staging myself, but given that it won't propagate to master that fast in any case, I am not yet convinced that I should cut the recommended week for maintainer reaction too short
* I will probably merge on maintainer approval within a few hours (unless someone does it faster)
* I tried to run NixOS tests just in case, but there is an unrelated issue that I did not get around to fix.
