From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: init at 0.1.6
Date: Tue, 09 Sep 2025 15:56:14 +0000
Message-ID: <436754.c3271338620@nixpkgs.nixlore.dev>
In-Reply-To: <436754@nixpkgs.nixlore.dev>
References: <436754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436754#issuecomment-3271338620
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcusramberg I think this PR is ready for review. `nixpkgs-review` passes on linux, but fails on darwin. On darwin and linux, `nix-build -A prek .` passes.
