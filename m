From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.0
Date: Thu, 11 Jun 2026 19:55:33 +0000
Message-ID: <512341.c4684417137@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341#issuecomment-4684417137
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, merging this will break the module and all existing instances. We need to update the module alongside.

Instead of completely halting, can we introduce 16 (or 16.1) as a separate package named `stalwart_0_16` and an assert in the module to highlight incompatibility 0.16 until the module is updated?
