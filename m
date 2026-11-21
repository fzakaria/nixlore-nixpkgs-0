From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pangolin: permission denied while trying to read acme.json
Date: Sat, 21 Nov 2026 16:17:14 +0000
Message-ID: <588978.c7065529764@nixpkgs.nixlore.dev>
In-Reply-To: <588978@nixpkgs.nixlore.dev>
References: <588978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588978#issuecomment-7065529764
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did your `tmpfile.rules` workaround end up working? What I've done from my end is override the Traefik service to run as the `pangolin` user, but that's likely not as secure as adjusting the ACLs (if it's possible to do so without adjusting the permission bits, because Traefik complains if the `acme.json` permission isn't set to `600`).

Unfortunately it doesn't work for me because my ACL rules are conflicting with the ones present in the module. I haven't tried to forcefully overwrite them yet.
