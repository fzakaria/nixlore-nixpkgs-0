From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various repart image simplifications
Date: Tue, 03 Feb 2026 13:33:25 +0000
Message-ID: <485954.r3745307932@nixpkgs.nixlore.dev>
In-Reply-To: <485954@nixpkgs.nixlore.dev>
References: <485954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485954#pullrequestreview-3745307932
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

about the most recent commit, 91787ae8ad009084ffe9d9f0b17f98ab03c5a18d:

> I don't think there's really a reason not to do this by default?

systemd-repart supports [deriving the size of the verity hash partition from a configured maximum size of the corresponding data partition](https://github.com/systemd/systemd/commit/d3032e651e2131c47d276e3fbdcbdf9fc51c8ef9) since 258. Minimizing the hash partition is not necessarily always a goal, especially when targeting long-lived physical machines making use of some A/B update scheme, rather than virtual machines that are potentially fully replaced on upgrade.
