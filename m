From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: show live Ninja build log
Date: Tue, 08 Dec 2026 14:39:18 +0000
Message-ID: <597538.c7520403114@nixpkgs.nixlore.dev>
In-Reply-To: <597538@nixpkgs.nixlore.dev>
References: <597538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597538#issuecomment-7520403114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not realize this was a strict policy. You mean under any circumstances?

Self-merges should be avoided at all cost yes. It's a general policy. Some very specific cases exist and can be tolerated (maintainer self-merging on something is 100% confident about and no other reviewers can provide a review for instance).

Don't hesitate to ping me if you need reviews.

> Where is the source for the nixpkgs-ci bot so I can correct this special case?

I'm not sure we should special-case it. If in 6 months the number of rebuilds grows too much we might need to really go through staging.
