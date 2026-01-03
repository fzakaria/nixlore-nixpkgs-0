From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/cgit: add gitHttpBackend options
Date: Sat, 03 Jan 2026 18:33:27 +0000
Message-ID: <476647.c3707263941@nixpkgs.nixlore.dev>
In-Reply-To: <476647@nixpkgs.nixlore.dev>
References: <476647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476647#issuecomment-3707263941
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have added it to `nixos/doc/manual/release-notes/rl-2511.section.md` as the backport is effectively adding this to the 25.11 release, no?

Might seem strange to add to release notes after the release, but that seems to be how it's done. i.e. here's a change backported to 25.05, updating its release note: https://github.com/NixOS/nixpkgs/commit/a3f56d583f378ed50b3ff5e31ea0286be4abeb05

(sorry for the back & forth, I could have been clearer)
