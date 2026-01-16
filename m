From: "djedlajn" <djedlajn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Fri, 16 Jan 2026 18:15:14 +0000
Message-ID: <480523.c3761240076@nixpkgs.nixlore.dev>
In-Reply-To: <480523@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#issuecomment-3761240076
X-GitHub-Login: djedlajn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed review feedback:
- Changed `rev` to `tag` in fetchFromGitHub
- Moved files to `$out/libexec/mole` with wrapper in `$out/bin`
- Removed passthru.tests (script uses `set -u` and requires HOME)
- Added maintainer

Depends on #480771 (maintainer entry)
