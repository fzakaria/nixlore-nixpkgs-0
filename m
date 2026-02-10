From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 10 Feb 2026 23:16:46 +0000
Message-ID: <487711.rc2790736358@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2790517935@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2790517935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2790736358
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh b/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh

One of the main reasons not to inherit argv is because some executables will use `arv0` to look around their directory for other executables to run. Node won't do that, mainly because it cannot since it should know it's not guaranteed to have itself as it's argv0
