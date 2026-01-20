From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: set MYSQLD_EXECUTABLE in extraCmakeFlags for mysql backend
Date: Tue, 20 Jan 2026 04:21:49 +0000
Message-ID: <481566.c3770975199@nixpkgs.nixlore.dev>
In-Reply-To: <481566@nixpkgs.nixlore.dev>
References: <481566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481566#issuecomment-3770975199
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `extraBuildInputs` I tried:
`++ lib.optionals (backend == "mysql") [ mariadb (lib.getBin mariadb) ]`
and
`++ lib.optionals (backend == "mysql") [ (lib.getBin mariadb) ]`

neither did the trick. 

Should we just make https://github.com/KDE/akonadi/commit/07c4196d0a4f90dd56abd80afc870e2196b8505c a patch?
