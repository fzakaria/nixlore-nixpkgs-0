From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Sat, 17 Oct 2026 12:01:22 +0000
Message-ID: <564651.c6233643296@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6233643296
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rntpts I was planning to extend this to Rust/Go eventually (originally just for `strictDeps`), but if you're moving towards `buildRustPackage` enabling `structuredAttrs` by default as well, you could maybe take something like this on board. There's still a lot of cargo-culting (ha!) going on with setting these flags.
