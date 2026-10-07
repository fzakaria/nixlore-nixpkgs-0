From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of system libraries in Rust crates
Date: Wed, 07 Oct 2026 19:44:12 +0000
Message-ID: <570943.c6045516512@nixpkgs.nixlore.dev>
In-Reply-To: <570943@nixpkgs.nixlore.dev>
References: <570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570943#issuecomment-6045516512
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance this can be added as a hook to `buildRustPackage` that can be turned off if needed so that it's obvious that there's a hidden vendored package while the derivation is being initially made/tested?

this is the goal of https://github.com/NixOS/nixpkgs/pull/537108. we want to fix (at least the major/most widely used) breakage before we ship that, though.
