From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: fix guestagents resolvement with resolve-argv0
Date: Fri, 18 Jul 2025 13:38:47 +0000
Message-ID: <426377.c3089516158@nixpkgs.nixlore.dev>
In-Reply-To: <426377@nixpkgs.nixlore.dev>
References: <426377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426377#issuecomment-3089516158
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does 1.2.0 not fix the problem? https://github.com/NixOS/nixpkgs/pull/423960
It includes 2 patches about guestagent look up problems.  https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3055045265

Personally I didn't against this problem even used 1.1.1 in my NixOS and macOS+home-manager. Are you using nix-darwin likely #419596?
