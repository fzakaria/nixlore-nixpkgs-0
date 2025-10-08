From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Wed, 08 Oct 2025 18:19:51 +0000
Message-ID: <449925.r3315941946@nixpkgs.nixlore.dev>
In-Reply-To: <449925@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#pullrequestreview-3315941946
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good start, but most of these utilities wouldn't be usable on all systems. Needs:

1. provide executable in buildInput to patch shebangs of some of the executables so they run at all on NixOS
2. Patch the locations of executables to the nix store
3. Either optionally or unconditoinally add gnutls so the crypto util can be build
4. Add dtc to build inputs so libfdt can be accessed.
