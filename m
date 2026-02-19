From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Thu, 19 Feb 2026 18:03:09 +0000
Message-ID: <492100.c3928938705@nixpkgs.nixlore.dev>
In-Reply-To: <492100@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#issuecomment-3928938705
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-ci I understand that all changes to the `ci` directory should generally be backported, but I’m unclear on how we’ll want to handle this, https://github.com/NixOS/nixpkgs/pull/492160, and https://github.com/NixOS/nixpkgs/pull/492189, as the changes are definitely non‐backportable (the added Nixpkgs config won’t be supported on 25.11 – although I suppose we could backport that harmlessly – and we certainly won’t be able to backport the drop of the platform to 26.05). Thoughts?
