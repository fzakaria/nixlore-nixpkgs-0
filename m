From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/ecosia-browser: init stable
Date: Fri, 24 Jul 2026 14:33:04 +0000
Message-ID: <544953.rc3646070940@nixpkgs.nixlore.dev>
In-Reply-To: <544953.patch.9d82ae1c7e61@nixpkgs.nixlore.dev>
References: <544953@nixpkgs.nixlore.dev> <544953.patch.9d82ae1c7e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544953#discussion_r3646070940
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecosia-browser/package.nix b/pkgs/by-name/ec/ecosia-browser/package.nix

just noting this here for the record: as per snapcraft, the latest stable ecosia is 150.1.7871.10. the exact match for that version does not seem to exist as a chromium release, but the closest we can find is https://chromereleases.googleblog.com/2026/06/chrome-beta-for-desktop-update_01461772900.html, which was released june 10th (chromium releases are uniquely identified by the last two parts of the version number aiui). this would mean ecosia is missing 1.5 months of security fixes from upstream chromium. can you confirm that this is not the case? if this is the case, it would contradict with the existing policy of browser forks in Nixpkgs needing to stay up-to-date with upstreams.
