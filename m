From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: assert user's membership in podman
Date: Fri, 10 Jul 2026 04:24:56 +0000
Message-ID: <536388.c4931974356@nixpkgs.nixlore.dev>
In-Reply-To: <536388@nixpkgs.nixlore.dev>
References: <536388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536388#issuecomment-4931974356
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am withdrawing this pull request.

I had some frustrations setting up an OCI-container with podman, that's supposed to be running rootless. It has some implicit requirements on the user's settings, that were neither documented nor checked during `nixos-rebuild`. At the time of it's creation, the NixOS wiki page about podman presented adding the user to the podman group as the goto solution. This has been fixed nowadays.

Thanks to everybody, who have taken the time to review this PR.
