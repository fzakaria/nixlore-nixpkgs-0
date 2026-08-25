From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: backport icon theme fix
Date: Tue, 25 Aug 2026 10:17:49 +0000
Message-ID: <556317.c5408979120@nixpkgs.nixlore.dev>
In-Reply-To: <556317@nixpkgs.nixlore.dev>
References: <556317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556317#issuecomment-5408979120
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main slow-down here (on Hydra) is that qtbase has a long dependency chain which isn't marked as big-parallel, so normally it gets just `--cores 2`, and consequently it takes hours.
