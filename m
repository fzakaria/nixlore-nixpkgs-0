From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Sun, 28 Dec 2025 10:39:49 +0000
Message-ID: <473068.r3614626371@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#pullrequestreview-3614626371
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had experimented with suid-less systems recently, and also picked the polkit patch enabling the socket activated agent helper. All that was needed was adding the socket to `sockets.target`, and that is being done here. This does look pretty good at a glance. I do plan on adding a suid-less nixos test testing run0, polkit and pam afteri get around to adding `account-utils` as an option. I'll do a more detailed review later today.
