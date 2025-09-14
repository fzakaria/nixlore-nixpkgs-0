From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tbb: tbb_2020 -> tbb_2022; tbb_2020: drop; onetbb: rename from `tbb_2022`
Date: Sun, 14 Sep 2025 19:45:04 +0000
Message-ID: <442977.c3289828637@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977#issuecomment-3289828637
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ACK on embree2 and embreex. It's sad to see it go considering my PhD data procesing pipeline is greatly accelerated by it, but that thing is stuck on python310 anyway. Dropping them should not affect the affordance of trimesh, only speed. LGTM
