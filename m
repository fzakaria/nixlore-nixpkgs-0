From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:40:30 +0000
Message-ID: <444470.rc2369355122@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369254799@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369254799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369355122
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/fix-cygwin-build.patch b/pkgs/development/libraries/boost/fix-cygwin-build.patch

I'm not sure exactly.  It looks like cygwin has been sitting on a huge swath of changes like this in their repos, but they are for a much older version.  I'll have to look into upstreaming it.
