From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: assert user's membership in podman
Date: Sat, 04 Jul 2026 14:56:15 +0000
Message-ID: <536388.c4882561974@nixpkgs.nixlore.dev>
In-Reply-To: <536388@nixpkgs.nixlore.dev>
References: <536388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536388#issuecomment-4882561974
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Indeed. It seems that podman oci-containers do not need nor use the podman group membership. Thanks for pointing it out.

Instead a rootless container needs a home directory and configured sub UID and GID ranges. I have adapted the assertions and documentation accordingly.
