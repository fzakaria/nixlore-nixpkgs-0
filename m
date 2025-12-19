From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto25: init at 25.0.1.9.1
Date: Fri, 19 Dec 2025 14:02:14 +0000
Message-ID: <472392.rc2635198665@nixpkgs.nixlore.dev>
In-Reply-To: <472392.patch.0798dd88d03c@nixpkgs.nixlore.dev>
References: <472392@nixpkgs.nixlore.dev> <472392.patch.0798dd88d03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472392#discussion_r2635198665
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix

Instead of adding `extraNativeBuildInputs`, I might as well simply add `pandoc` to all corretto builds, eventhough it is only used starting at v25. 🤔
