From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {_7zz,_7zip-zstd}/setup-hook.sh: don't extract alternate streams; allow safe parent symlinks; _7zip-zstd: install 7z.so on darwin
Date: Fri, 11 Sep 2026 03:01:25 +0000
Message-ID: <562093.c5628800413@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093#issuecomment-5628800413
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed for each explicitly touched package that their .app bundles have correct signatures. The only one that doesn't is LMStudio - and it has it broken on current master too.
