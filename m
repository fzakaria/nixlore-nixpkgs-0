From: "legacynode" <legacynode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: align package with upstream Nix definition
Date: Sat, 07 Nov 2026 12:33:18 +0000
Message-ID: <575852.c6706992476@nixpkgs.nixlore.dev>
In-Reply-To: <575852@nixpkgs.nixlore.dev>
References: <575852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575852#issuecomment-6706992476
X-GitHub-Login: legacynode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Rebased onto master, dropped the duplicate 2.4.0 update, and squashed the remaining changes into one commit. The standard Go builder now uses Go 1.26.10; the package build, Go tests and install check passed on x86_64-linux.
