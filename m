From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-launcher: 8.3.0 -> 9.0.2
Date: Tue, 25 Nov 2025 02:10:43 +0000
Message-ID: <452803.rc2558317151@nixpkgs.nixlore.dev>
In-Reply-To: <452803.rc2558190337@nixpkgs.nixlore.dev>
References: <452803@nixpkgs.nixlore.dev> <452803.rc2558190337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452803#discussion_r2558317151
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parallel-launcher/fix-paths.patch b/pkgs/by-name/pa/parallel-launcher/fix-paths.patch

This works as-is since our wrapper adds discord-rpc to LD_LIBRARY_PATH. If you recommend substituting the full store path here, that can be done. That might get a little weird with this being an optional dependency, though.
