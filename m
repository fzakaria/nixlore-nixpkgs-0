From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cef-binary: 147.0.10 -> 149.0.5
Date: Tue, 23 Jun 2026 19:25:36 +0000
Message-ID: <522930.c4782702882@nixpkgs.nixlore.dev>
In-Reply-To: <522930@nixpkgs.nixlore.dev>
References: <522930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522930#issuecomment-4782702882
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 149 breaks fetching Cinemeta metadata and TMDB thumbnails for stremio-linux-shell. Still figuring out why.

https://github.com/NixOS/nixpkgs/pull/534711 will unblock this. stremio-linux-shell moved from CEF to webkitgtk in version 1.0.0-beta.14.
