From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] segger-jlink: drop
Date: Mon, 06 Oct 2025 07:20:43 +0000
Message-ID: <447868.c3370251223@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868#issuecomment-3370251223
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Command line binaries should be added to the headless package

`segger-jlink-headless` was created specifically to provide `libjlinkarm.so`. I'd be happy to have the non-gui tools in nixpkgs as well, but I'd rather readd them in a separate output or derivation in another PR.
