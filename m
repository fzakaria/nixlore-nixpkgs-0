From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Sun, 06 Sep 2026 03:41:41 +0000
Message-ID: <536538.c5556686757@nixpkgs.nixlore.dev>
In-Reply-To: <536538@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#issuecomment-5556686757
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no.. it's just a badly-assigned error location. This is what you get when the `.extraConfig …` settings are in a nixos-container config.  All the more reason for updates in the release notes, though.
