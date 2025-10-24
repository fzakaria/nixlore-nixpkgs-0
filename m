From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waydroid-nftables: init
Date: Fri, 24 Oct 2025 23:50:41 +0000
Message-ID: <455257.c3445266262@nixpkgs.nixlore.dev>
In-Reply-To: <455257@nixpkgs.nixlore.dev>
References: <455257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455257#issuecomment-3445266262
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought about it and took it a step further to reduce the manual effort - the next commit sets `waydroid-nftables` by default in the `virtualisation.waydroid.package` if nftables is enabled on the system. Also updated the release notes for the respective changes.
