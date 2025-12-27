From: "chungyinleo" <chungyinleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qbt_go: init at v2.2.0
Date: Sat, 27 Dec 2025 13:34:34 +0000
Message-ID: <474398.c3693981344@nixpkgs.nixlore.dev>
In-Reply-To: <474398@nixpkgs.nixlore.dev>
References: <474398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474398#issuecomment-3693981344
X-GitHub-Login: chungyinleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to patch the source code directly in postPatch and renamed the package directory. This ensures that the binary name, --help output, and shell completions are all natively consistent without needing to regex-patch the generated completion scripts.
