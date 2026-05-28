From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 07:12:05 +0000
Message-ID: <524984.c4561606122@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#issuecomment-4561606122
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also its probably pretty unlikely the perchunpak uses all 43 or however many plugins...

i don't see much value in adding them for adding them's sake. perchunpak should add the plugins used by perchunpak, and future users can add their own/request them

rust packages are quite expensive (disk space + computation) to build. i don't think we should build them unless we absolutely have to
