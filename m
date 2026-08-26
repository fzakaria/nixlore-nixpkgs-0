From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Wed, 26 Aug 2026 10:44:06 +0000
Message-ID: <549249.rc3861966019@nixpkgs.nixlore.dev>
In-Reply-To: <549249.patch.8fe3d8e73f16@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.patch.8fe3d8e73f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3861966019
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qauld/package.nix b/pkgs/by-name/qa/qauld/package.nix

i think auto update will fail because upstream have cargo lock file in gitignore and iirc updatebot is just coping the lock file from src...

maybe its worth it to open and issue/PR there and have them put the lock file in repo properly
