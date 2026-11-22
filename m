From: "wiesenklee" <wiesenklee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pangolin: permission denied while trying to read acme.json
Date: Sun, 22 Nov 2026 02:11:46 +0000
Message-ID: <588978.c7072751706@nixpkgs.nixlore.dev>
In-Reply-To: <588978@nixpkgs.nixlore.dev>
References: <588978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588978#issuecomment-7072751706
X-GitHub-Login: wiesenklee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have this issue bothering me for the last months, no certificate shows valid in the pangolin dashboard and all private resources are using the self-signed newt-fallback ssl certificate. I've already tried to fix the permissions with ACL manually, without the tmpfile implementation, and as far as i remember traefik was still complaining about too open permission. it somehow noticed that ACL change.
