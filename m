From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Fri, 22 May 2026 18:16:25 +0000
Message-ID: <497402.c4521606785@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#issuecomment-4521606785
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stebalien IMO, it is a bit of a problem building on two fetchtorrent backends, and having differing behavior for them. It's possible that aria2 would be better than both rqbit and transmission, and that it would support all the use-cases. If possible I would support standardizing on a single backend. It's regrettable that we have to work with two different clients to get the behaviour/reliability that we seek.
