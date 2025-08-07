From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vpkedit_4.4.2_=E2=86=92_5.0.0-beta.1?=
Date: Thu, 07 Aug 2025 04:09:49 +0000
Message-ID: <431484.c3162380840@nixpkgs.nixlore.dev>
In-Reply-To: <431484@nixpkgs.nixlore.dev>
References: <431484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431484#issuecomment-3162380840
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting nearer, only hang up I'm at currently is that minizip-ng has a configure_file() call in their current CMakeLists.txt for bzip2 (using the gitlab master, not the sourceware repo), which I'm not exactly sure how I can workaround it.

If anyone sees this and has ideas, lmk, will ask on Matrix tomorrow.
