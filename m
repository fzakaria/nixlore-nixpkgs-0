From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {_7zz,_7zip-zstd}/setup-hook.sh: don't extract alternate streams; allow safe parent symlinks; _7zip-zstd: install 7z.so on darwin
Date: Fri, 11 Sep 2026 14:22:56 +0000
Message-ID: <562093.c5635889177@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093#issuecomment-5635889177
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created relevant issues for all the broken packages:

* #562302 (indirect dep of `voicevox`)
* #562303
* #562305
* #562307

IMO `jprofiler` can be fixed here directly. `isle-portable` I can't test since it's a paid product.
