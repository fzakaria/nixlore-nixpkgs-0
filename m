From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Rust Tarmageddon (CVE-2025-62518)
Date: Fri, 24 Oct 2025 17:30:49 +0000
Message-ID: <455265.c3444199068@nixpkgs.nixlore.dev>
In-Reply-To: <455265@nixpkgs.nixlore.dev>
References: <455265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455265#issuecomment-3444199068
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up, @niklaskorz. `devenv` can be marked off the list as it's not affected by the vulnerability.

The affected crate of ours is not distributed on nixpkgs. We'll [get it patched](https://github.com/cachix/devenv/pull/2241), but there's no need to rush a release through nixpkgs for `devenv` itself.
