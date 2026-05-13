From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crash: init at 9.0.3
Date: Wed, 13 May 2026 05:35:49 +0000
Message-ID: <507180.rc3231737840@nixpkgs.nixlore.dev>
In-Reply-To: <507180.rc3222941029@nixpkgs.nixlore.dev>
References: <507180@nixpkgs.nixlore.dev> <507180.rc3222941029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507180#discussion_r3231737840
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash/crash-replace-hardcoded-paths.patch b/pkgs/by-name/cr/crash/crash-replace-hardcoded-paths.patch

I wasn't sure about applying multiple substitutions with `substituteInPlace` across a bunch of different files (compared to applying a single patch). Updating this will probably be annoying though, so I can change this if that would be preferred.
