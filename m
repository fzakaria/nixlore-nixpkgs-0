From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] autopsy: 4.21.0 -> 4.22.1
Date: Wed, 04 Mar 2026 10:58:48 +0000
Message-ID: <475476.c3996783947@nixpkgs.nixlore.dev>
In-Reply-To: <475476@nixpkgs.nixlore.dev>
References: <475476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475476#issuecomment-3996783947
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autopsy 4.21 fails to build on nixos 25.11, because the sleuthkit version is incompatible with the one in 25.11.

Backporting this update should fix that.
