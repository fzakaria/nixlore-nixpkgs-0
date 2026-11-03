From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno{,-cli}: unpin nodejs_22
Date: Tue, 03 Nov 2026 02:24:17 +0000
Message-ID: <582079.c6593813622@nixpkgs.nixlore.dev>
In-Reply-To: <582079@nixpkgs.nixlore.dev>
References: <582079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582079#issuecomment-6593813622
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My recollection is that (entirely because of upstream) the canvas dependency comes and goes for different releases of Bruno -- the reason why the giflib line you removed was conditional instead of just always applied. Anyway, I don't remember exactly the details so I'm down for ripping out the stuff you removed here and if it breaks next version we can revisit.
