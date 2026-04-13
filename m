From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: migrate to by-name, modernize derivation
Date: Mon, 13 Apr 2026 21:58:29 +0000
Message-ID: <497265.rc3076046269@nixpkgs.nixlore.dev>
In-Reply-To: <497265.rc2999072270@nixpkgs.nixlore.dev>
References: <497265@nixpkgs.nixlore.dev> <497265.rc2999072270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497265#discussion_r3076046269
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The override interface remains unchanged in this PR; `withPortAudio` and `withPulseAudio` work the same as before.
