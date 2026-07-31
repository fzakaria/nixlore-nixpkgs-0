From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/*: Fix some pkgs.systemd references
Date: Fri, 31 Jul 2026 12:24:58 +0000
Message-ID: <547726.r4828437809@nixpkgs.nixlore.dev>
In-Reply-To: <547726@nixpkgs.nixlore.dev>
References: <547726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547726#pullrequestreview-4828437809
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(as the ifstate maintainer)

Thx, I seem to have overlooked this when it was introduced in https://github.com/dramforever/nixpkgs/commit/1e4eb2df3fe59c4ef9a20830a18ae2771b8bfa45. Funnily enough I've done the same yesterday in my system configurations.

Also, great catch, that the sore path for the inited systemd and normal systemd don't necessarily need to be the same.

I think this probably should also be backported.

---

The other change also seems correct to me.

Reviewed-by: MarcelCoding <MarcelCoding@users.noreply.github.com>
