From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Fri, 02 Jan 2026 12:40:35 +0000
Message-ID: <475582.c3705247792@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3705247792
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my security team hat on:

The policy for fast-paced security policy has not been applied evenly to everything in the past, but we are committed to applying it more consistently going forward. That means without any active committers on the maintainers list contributing to this package it will be removed rather than kept. Updates provided by r-ryantm can appear fast, but that's not a guarantee and with browsers we need to ship them fast consistently.

The migration path for existing users would be the librewolf source package, that currently has two committers.
