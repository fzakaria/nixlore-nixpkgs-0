From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] pizauth: 1.0.11 -> 1.1.0
Date: Tue, 16 Jun 2026 09:53:55 +0000
Message-ID: <532246.c4717209483@nixpkgs.nixlore.dev>
In-Reply-To: <532246@nixpkgs.nixlore.dev>
References: <532246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532246#issuecomment-4717209483
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a 2nd thought, this is not eligible for a backport - it has a breaking change for Systemd `pizauth.service` users - it enables/requires users to avoid uding `systemd-notify` in the config file.

These commits though, _are_ for sure eligible for a backport:

- https://github.com/NixOS/nixpkgs/pull/532263
