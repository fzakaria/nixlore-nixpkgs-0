From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-language-server: init at 6.16.2
Date: Thu, 18 Sep 2025 19:58:03 +0000
Message-ID: <444038.rc2360978984@nixpkgs.nixlore.dev>
In-Reply-To: <444038.rc2360935937@nixpkgs.nixlore.dev>
References: <444038@nixpkgs.nixlore.dev> <444038.rc2360935937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444038#discussion_r2360978984
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-language-server/package-lock.json b/pkgs/by-name/pr/prisma-language-server/package-lock.json

If it has been broken, we might also make upstream aware and ask them to fix it before creating our own.
lock files highly increase the size of the repo and we might want to avoid them if possible (even tho the package seems to be quite small).
