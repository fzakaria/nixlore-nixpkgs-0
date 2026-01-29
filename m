From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost187 -> boost189
Date: Thu, 29 Jan 2026 16:22:46 +0000
Message-ID: <460515.c3818756267@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515#issuecomment-3818756267
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron maybe we should pin those packages to use an older `boost`? As an example, I found that `srsran` (even with the update at https://github.com/NixOS/nixpkgs/pull/483942 applied), passes the `configurePhase` with `boost188`.
