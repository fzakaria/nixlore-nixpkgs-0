From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprlandPlugins.hy3: Will not load on unstable because it has not been built against 0.52.x of Hyprland
Date: Fri, 14 Nov 2025 22:59:45 +0000
Message-ID: <461697.c3534981548@nixpkgs.nixlore.dev>
In-Reply-To: <461697@nixpkgs.nixlore.dev>
References: <461697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461697#issuecomment-3534981548
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps i'm missing something here, but your comment says

> url = "github:outfoxxed/hy3/hl0.51.0"; # where {version} is the hyprland release version

so here you're on hy3, but you're trying to use hyprland 0.52.x, so you're not doing what your own comment says to do, since it doesn't look like hy3 has a version 0.52.x yet. is my understanding correct? 

things you may be able to try:
- try using the master hy3 branch rather than the tag
- making hy3's nixpkgs input follow hyprland's nixpkgs input
