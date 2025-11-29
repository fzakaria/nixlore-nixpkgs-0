From: "aktowns" <aktowns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: broken after staging-next 2025-11-02 merge
Date: Sat, 29 Nov 2025 23:26:07 +0000
Message-ID: <461890.c3592020579@nixpkgs.nixlore.dev>
In-Reply-To: <461890@nixpkgs.nixlore.dev>
References: <461890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461890#issuecomment-3592020579
X-GitHub-Login: aktowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was experiencing the same issue with protontricks as @Wulfsta and @sableseyler, a temporary workaround for me was to install protontricks from `25.05` (something like `protontricks.package = pkgs.oldstable.protontricks;`).

Which caused protontricks to fail to autodetect my proton prefix so had to specify it manually (ie `PROTON_VERSION="Proton Experimental" protontricks 1091500 vcrun2022`)
