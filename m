From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add darwin support
Date: Sat, 07 Nov 2026 20:00:55 +0000
Message-ID: <584663.c6712326586@nixpkgs.nixlore.dev>
In-Reply-To: <584663@nixpkgs.nixlore.dev>
References: <584663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584663#issuecomment-6712326586
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really makes no sense for this to live in -unwrapped when there is no wrapping ever necessary on macOS.

Thank you for the review; I agree, I was a bit confused because wrapped version seemed very NixOS specific -- should it look like `if darwin then stdenv.mkDerivation { ... } else buildRuntimeEnv { ... }` etc?. This looked a bit asymmetrical to me. Or does it need a bigger refactor?
