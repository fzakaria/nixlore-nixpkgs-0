From: "tbertels" <tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 25.07 -> 26.01-master
Date: Thu, 08 Jan 2026 17:26:46 +0000
Message-ID: <478094.c3724908425@nixpkgs.nixlore.dev>
In-Reply-To: <478094@nixpkgs.nixlore.dev>
References: <478094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478094#issuecomment-3724908425
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct tag is https://github.com/mpc-qt/mpc-qt/releases/tag/v26.01

v26.01-master was incorrectly tagged on a commit common to both the 26.01 branch and master.
Though I don't think that's the reason for this incorrect PR since 25.07-master was tagged (months ago) on a commit unique to master and the bot still opened https://github.com/NixOS/nixpkgs/pull/474564.
