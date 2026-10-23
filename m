From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Fri, 23 Oct 2026 08:51:45 +0000
Message-ID: <569846.rc4357785300@nixpkgs.nixlore.dev>
In-Reply-To: <569846.rc4326318167@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.rc4326318167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4357785300
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix

I've been thinking about this some more, and I realized that passing the cargo deps to each package would make it really annoying for users to override the version (right now you can just override fluxerHashes and it'll fetch the correct cargo deps for the new version). Do you have any suggestions?
