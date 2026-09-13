From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unciv: update to 4.22.11 and add Darwin app bundle support
Date: Sun, 13 Sep 2026 20:25:53 +0000
Message-ID: <521745.c5655895720@nixpkgs.nixlore.dev>
In-Reply-To: <521745@nixpkgs.nixlore.dev>
References: <521745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521745#issuecomment-5655895720
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish I could help you more with the Darwin build, but I've stopped using nix-darwin. Networking issues can be tough to troubleshoot without hands-on experience; you could try pinging the `darwin-maintainers` team and hopefully someone there will be able to help it build successfully.

I'm currently running nixpkgs-review with sandboxing disabled for testing, but I'd ideally prefer to get it building cleanly in Hydra across all platforms.
