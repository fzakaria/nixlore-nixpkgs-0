From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Fri, 20 Feb 2026 15:28:52 +0000
Message-ID: <490382.c3935597962@nixpkgs.nixlore.dev>
In-Reply-To: <490382@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#issuecomment-3935597962
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated package request for upstream changes:
* `versionCheckHook` is now used for a simple binary test.
* The patch for the `pgrep` command to correctly find the driver binary is now obsolete - upstream adjusted the command to account for this.
