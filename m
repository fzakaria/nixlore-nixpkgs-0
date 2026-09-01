From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] xeus-cpp: init at 0.10.0
Date: Tue, 01 Sep 2026 11:13:42 +0000
Message-ID: <558639.c5493065205@nixpkgs.nixlore.dev>
In-Reply-To: <558639@nixpkgs.nixlore.dev>
References: <558639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558639#issuecomment-5493065205
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems xeus-cpp is not exposed in pkgs, likely because the removed https://github.com/NixOS/nixpkgs/pull/537184/changes/1e45dae2aae915e2c6fc7e45894f519f0c6888c9 was doing double duty. In this case i think it is fine to add a non-cherry-picked commit to fix it.
