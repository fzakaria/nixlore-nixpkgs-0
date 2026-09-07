From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoat-desktop: 1.4.2 -> 1.5.3
Date: Mon, 07 Sep 2026 20:05:59 +0000
Message-ID: <554689.c5575186404@nixpkgs.nixlore.dev>
In-Reply-To: <554689@nixpkgs.nixlore.dev>
References: <554689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554689#issuecomment-5575186404
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok i found the problem with the help of some guys in the matrix chat. Seems like pnpm_11 got bumped from 11.22.0 to 11.25.0; me having not rebased the master branch resulted in building while you guys, which seemed to have it up-to-date, failed on building it.
