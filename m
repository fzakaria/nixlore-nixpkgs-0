From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-jfx-bin-{17,21,25}: init
Date: Tue, 23 Sep 2025 02:22:36 +0000
Message-ID: <426266.c3322137670@nixpkgs.nixlore.dev>
In-Reply-To: <426266@nixpkgs.nixlore.dev>
References: <426266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426266#issuecomment-3322137670
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does not output its jmods for some reason.

This is because of [JEP 493](https://openjdk.org/jeps/493) so we should probably figure out a way to start supporting it -- especially since it makes images smaller.
