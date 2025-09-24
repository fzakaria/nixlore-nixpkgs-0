From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sss: init at 2.9.7
Date: Wed, 24 Sep 2025 14:01:48 +0000
Message-ID: <443378.c3328660170@nixpkgs.nixlore.dev>
In-Reply-To: <443378@nixpkgs.nixlore.dev>
References: <443378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443378#issuecomment-3328660170
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concern there was shadowing `python3Packages.sss` from Pypi's `sss` name holder: Simple Scrum System.
However, the repo is not present anymore and their last release was 15 years ago.
Hence, I'm fine with having this package using the `python3Packages.sss` attribute path.
