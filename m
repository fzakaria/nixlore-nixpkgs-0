From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] nixos/captive-browser: remove the udhcpc wrapper unless required
Date: Fri, 06 Feb 2026 22:46:15 +0000
Message-ID: <487779.c3862921177@nixpkgs.nixlore.dev>
In-Reply-To: <487779@nixpkgs.nixlore.dev>
References: <487779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487779#issuecomment-3862921177
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I've tested this by porting the patch to nixos-unstable and building my config there (manually configuring `programs.captive-browser.dhcp-dns` to use the wrapper, to trigger the fallback logic.
