From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/utmp: init, audit: 4.2 -> 4.2.1
Date: Thu, 30 Jul 2026 08:20:32 +0000
Message-ID: <547227.c5128373602@nixpkgs.nixlore.dev>
In-Reply-To: <547227@nixpkgs.nixlore.dev>
References: <547227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547227#issuecomment-5128373602
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still may want to fetch the systemd commit (`comm="systemd-update-"` is not exactly descriptive) into our systemd package, but at least utmp isn't acutely broken now.
