From: "koalalorenzo" <koalalorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-se: 0.1.4 -> 0.2.1
Date: Fri, 02 Jan 2026 08:15:32 +0000
Message-ID: <476072.c3704724307@nixpkgs.nixlore.dev>
In-Reply-To: <476072@nixpkgs.nixlore.dev>
References: <476072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476072#issuecomment-3704724307
X-GitHub-Login: koalalorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @koalalorenzo this is nice work for your first PR! This is pretty much what you should be doing, but as you pointed out, 0.2.1 now requires the swift 6.2.0 compiler. Upgrading the swift toolchain in nix has always been a pretty big challenge and I wouldn't expect it to catch up to 6.2.0 very soon. So the unfortunate news might be this is blocked until that swift upgrade is finished. I do have a simple binary package available in my [`github:josh/nurpkgs#age-plugin-se`](https://github.com/josh/nurpkgs/blob/main/pkgs/remko/age-plugin-se.nix) flake if you want a workaround. I'm not quite sure if re-packaging the binary would be acceptable in nixpkgs itself, but maybe given the circumstances.

@remko @josh Should I then convert the PR to draft until https://github.com/NixOS/nixpkgs/issues/343210 is closed? What is the best way to handle this? :)
