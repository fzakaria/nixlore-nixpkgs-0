From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Fri, 09 Oct 2026 21:11:35 +0000
Message-ID: <568163.rc4234585903@nixpkgs.nixlore.dev>
In-Reply-To: <568163.rc4172801834@nixpkgs.nixlore.dev>
References: <568163@nixpkgs.nixlore.dev> <568163.rc4172801834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568163#discussion_r4234585903
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix b/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix

Indeed, thanks for the explanation... and reminder!

If you don't mind, I  went with the local patch, because it'll be very difficult to write this with `substituteInPlace` for me. I find it a lot easier to maintain and rebase a patch, if we ever need to carry this for other versions.
