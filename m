From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml11: 3.7.1 -> 4.4.0
Date: Sun, 03 Aug 2025 12:22:02 +0000
Message-ID: <430607.c3148386142@nixpkgs.nixlore.dev>
In-Reply-To: <430607@nixpkgs.nixlore.dev>
References: <430607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430607#issuecomment-3148386142
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems nix (and lix) itself uses this. Would a major upgrade be an issue? cc @nixos/nix-team

Edit: From the logs of the build, e.g., line [6453](https://github.com/NixOS/nixpkgs/pull/430607/checks#step:7:6453), it appears that the build itself passes, but there is at least an observable change in deserialization of dates (`"1979-05-27 07:32:00Z";` vs `"1979-05-27T07:32:00Z";`), which becomes visible during snapshot testing.
