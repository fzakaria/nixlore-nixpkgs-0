From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: fix book cover not showing up due to cache directory defaults to cps path under /nix/store/
Date: Mon, 11 Aug 2025 20:03:49 +0000
Message-ID: <432604.c3176715005@nixpkgs.nixlore.dev>
In-Reply-To: <432604@nixpkgs.nixlore.dev>
References: <432604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432604#issuecomment-3176715005
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pborzenkov sorry for the ping again

quick question, i tried this patch on my pre-existing deployment but i had to go manually create the cache directory and set the permission for it to work

would systemd only create directories for fresh units? or we’ll have to add a pre start script to create the cache directory?

i saw quite a few modules either creating directories in pre start script, or they just set the cache directory and permissions in service config (our approach here) and let systemd handle it for them
