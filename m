From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 06:34:21 +0000
Message-ID: <474601.rc2649510034@nixpkgs.nixlore.dev>
In-Reply-To: <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev> <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#discussion_r2649510034
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix

Are you sure nothing else uses `mpv-unwrapped.wrapper`? This will require a changelog note in the Nixpkgs docs.
