From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nodejs_24: 24.11.0 -> 24.11.1
Date: Tue, 02 Dec 2025 09:10:19 +0000
Message-ID: <466960.c3600989411@nixpkgs.nixlore.dev>
In-Reply-To: <466960@nixpkgs.nixlore.dev>
References: <466960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466960#issuecomment-3600989411
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the comment says:

> newer GYP versions have been patched to be more compatible with Nix sandbox[…], see https://github.com/NixOS/nixpkgs/pull/434742.

On `master`, we don't need to patch GYP (or barely) because it's mostly compatible with Nix sandbox. On 25.05, we are keeping the old internal patches, and therefore are reverting changes to keep using the version of `xcode_emulation.py` compatible with those patches.
