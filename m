From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: comply with freedesktop icon specification
Date: Fri, 17 Apr 2026 00:44:32 +0000
Message-ID: <491528.c4264425982@nixpkgs.nixlore.dev>
In-Reply-To: <491528@nixpkgs.nixlore.dev>
References: <491528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491528#issuecomment-4264425982
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We found a solution to this! large icons can go in $out/share/icons/ (no hicolor, no size). This is the solution we found for the 1024x1024 size icons as well
