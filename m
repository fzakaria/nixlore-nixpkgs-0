From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php85: init at 8.5.2
Date: Sat, 24 Jan 2026 16:24:42 +0000
Message-ID: <481104.c3794985473@nixpkgs.nixlore.dev>
In-Reply-To: <481104@nixpkgs.nixlore.dev>
References: <481104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481104#issuecomment-3794985473
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I'm bringing this up is that the CI is red and IIRC "no PR failures" means we get kicked out of the queue when trying to merge this.

EDIT: to be clear, the approaches outlined by @MattSturgeon are the workarounds I've seen for a while now on trying to push ~everything into by-name. I'd feel very uneasy to do this for versioned attributes like we have here for the reasons I explained above.
