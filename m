From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.starship: allow $STARSHIP_CONFIG to be a symlink in nushell integraion
Date: Sat, 05 Dec 2026 13:56:35 +0000
Message-ID: <597508.c7439158428@nixpkgs.nixlore.dev>
In-Reply-To: <597508@nixpkgs.nixlore.dev>
References: <597508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597508#issuecomment-7439158428
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the other shell types already allow symlinks because `test -f`, `[[ -f ]]`, and `os.path.isfile` all allow them.
