From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprprop: 0.1-unstable-2025-06-19 -> 0.1-unstable-2025-07-18
Date: Sun, 20 Jul 2025 07:25:52 +0000
Message-ID: <426814.c3093859959@nixpkgs.nixlore.dev>
In-Reply-To: <426814@nixpkgs.nixlore.dev>
References: <426814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426814#issuecomment-3093859959
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point I think it would be better to have all of these pointed to a common source (src), so we only need to merge update once for all of these. 

Downside would be that it would rebuild all the other packages like grimblast. But that shouldn't be a problem since these are cheap to build. 

PRs welcomed. Note that some hyprlandPlugins are also structured this way.
