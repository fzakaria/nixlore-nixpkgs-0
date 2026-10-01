From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: fix build
Date: Thu, 01 Oct 2026 07:36:45 +0000
Message-ID: <568901.c5926932353@nixpkgs.nixlore.dev>
In-Reply-To: <568901@nixpkgs.nixlore.dev>
References: <568901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568901#issuecomment-5926932353
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flyingpeakock transgui is behind master (rolling release) and was failing to build last update attempt as well: https://github.com/NixOS/nixpkgs/pull/541228

If you can't / won't be bothered to update and get it compiling before the freeze, just set its meta to broken. Regrettably I haven't had much luck sorting it out last time so I'll probably wait until after release to see if I can do anything about it.
