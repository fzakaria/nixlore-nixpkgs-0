From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: run the update-users-groups script in a systemd service
Date: Tue, 06 Jan 2026 17:02:57 +0000
Message-ID: <475306.c3715519359@nixpkgs.nixlore.dev>
In-Reply-To: <475306@nixpkgs.nixlore.dev>
References: <475306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475306#issuecomment-3715519359
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should get rid of the perl script altogether alongside the activation scripts. IMO Userborn should become the default.

can we do that? Iirc `nixos-enter` and `nixos-install` still rely on the perl script.
