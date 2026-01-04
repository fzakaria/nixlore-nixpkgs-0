From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Sun, 04 Jan 2026 07:45:21 +0000
Message-ID: <473282.c3707833268@nixpkgs.nixlore.dev>
In-Reply-To: <473282@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#issuecomment-3707833268
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And note that this is build time deps. Not runtime dependencies. The kernel derivation hash changes every staging bump too even if there was no change in kernel. Due to the build time deps almost being guaranteed to change.
