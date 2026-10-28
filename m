From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix python makeWrapperArgs with __structuredAttrs
Date: Wed, 28 Oct 2026 00:46:43 +0000
Message-ID: <575801.c6457606784@nixpkgs.nixlore.dev>
In-Reply-To: <575801@nixpkgs.nixlore.dev>
References: <575801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575801#issuecomment-6457606784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going ahead and merging this as the unresolved envs break things in extremely funny ways like esphome can no longer parse timezone values and just all values are invalid.
