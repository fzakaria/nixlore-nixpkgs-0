From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 25 Jul 2025 17:06:26 +0000
Message-ID: <428377.c3119530662@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#issuecomment-3119530662
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get away with not doing the replacements at all for simplicity? A `git clone` won’t apply them, right? `jq` generating a `sed` script scares me somewhat.
