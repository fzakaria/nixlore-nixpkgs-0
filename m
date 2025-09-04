From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `override` function back to `buildArmTrustedFirmware` results for backward compatibility
Date: Thu, 04 Sep 2025 11:49:42 +0000
Message-ID: <440077.c3253308514@nixpkgs.nixlore.dev>
In-Reply-To: <440077@nixpkgs.nixlore.dev>
References: <440077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440077#issuecomment-3253308514
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with an eval warning encouraging users to switch to the more extensible `overrideAttrs` for ATF related build parameters.

This seems like a step in the wrong direction, from defined public API to monkey-patching internals. I would prefer to go the other way, as someone with an out-of-tree TF-A package.
