From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valhalla: 3.6.3 -> 3.8.3
Date: Thu, 13 Aug 2026 11:52:57 +0000
Message-ID: <547718.c5280033166@nixpkgs.nixlore.dev>
In-Reply-To: <547718@nixpkgs.nixlore.dev>
References: <547718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547718#issuecomment-5280033166
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to do anything after merging the linked PR?

No, I don’t think so. We would only need to remove the added fix re. prime-server again, as it is redundant as soon as #547724 is merged. But this should not touch this PR as far as I’m concerned, it can be a later cleanup PR (or integrated into the prime-server PR, whatever is better)
