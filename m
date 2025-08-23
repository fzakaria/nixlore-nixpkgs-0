From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sat, 23 Aug 2025 17:06:58 +0000
Message-ID: <436020.c3217180874@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3217180874
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Emacs I am a bit divided on this issue.
On a hand, since the [XZ Incident](https://github.com/NixOS/nixpkgs/pull/300028) I do not believe in pre-compiled compressed tar balls.
On the other one, snapshot functionality from Git forges like cgit or github is basically a pre-compiled compressed tar ball.
So this was never a relevant argument to begin with.

Since less code is better code, I am fine with this.
