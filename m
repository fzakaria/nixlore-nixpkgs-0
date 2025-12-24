From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/installer/tools: use system's configured Nix for nixos-option
Date: Wed, 24 Dec 2025 18:59:44 +0000
Message-ID: <473908.c3690384039@nixpkgs.nixlore.dev>
In-Reply-To: <473908@nixpkgs.nixlore.dev>
References: <473908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473908#issuecomment-3690384039
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test installer.simple
@ofborg build lix.passthru.tests.installer
