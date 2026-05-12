From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crash: init at 9.0.3
Date: Tue, 12 May 2026 00:24:25 +0000
Message-ID: <507180.rc3222941029@nixpkgs.nixlore.dev>
In-Reply-To: <507180.patch.a1a3d915c0d3@nixpkgs.nixlore.dev>
References: <507180@nixpkgs.nixlore.dev> <507180.patch.a1a3d915c0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507180#discussion_r3222941029
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash/crash-replace-hardcoded-paths.patch b/pkgs/by-name/cr/crash/crash-replace-hardcoded-paths.patch

Is there a reason to vendor a patch like this instead of just using `substituteInPlace` (as you already do)? Feels like this could be brittle when updating.
