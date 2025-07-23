From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: migrate to by-name
Date: Wed, 23 Jul 2025 23:47:14 +0000
Message-ID: <427772.c3111455428@nixpkgs.nixlore.dev>
In-Reply-To: <427772@nixpkgs.nixlore.dev>
References: <427772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427772#issuecomment-3111455428
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the commits in this PR, as well as #427757, #427754 and #427572 are split in a non-atomic way: the package does not evaluate after the first commit is applied...
