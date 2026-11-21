From: "viapix" <viapix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pangolin: permission denied while trying to read acme.json
Date: Sat, 21 Nov 2026 13:48:29 +0000
Message-ID: <588978.c7063597217@nixpkgs.nixlore.dev>
In-Reply-To: <588978@nixpkgs.nixlore.dev>
References: <588978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588978#issuecomment-7063597217
X-GitHub-Login: viapix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did your `tmpfile.rules` workaround end up working? What I've done from my end is override the Traefik service to run as the `pangolin` user, but that's likely not as secure as adjusting the ACLs (if it's possible to do so without adjusting the permission bits, because Traefik complains if the `acme.json` permission isn't set to `600`).
