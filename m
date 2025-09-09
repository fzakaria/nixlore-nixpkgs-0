From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replace-workspace-values.py: fix missing key exception
Date: Tue, 09 Sep 2025 21:47:33 +0000
Message-ID: <439487.r3203459451@nixpkgs.nixlore.dev>
In-Reply-To: <439487@nixpkgs.nixlore.dev>
References: <439487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439487#pullrequestreview-3203459451
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks!

I assume you ran black on this -- could you split that into a separate commit?

Also, could you add a test for this (under `pkgs/build-support/rust/test/import-cargo-lock`)?
