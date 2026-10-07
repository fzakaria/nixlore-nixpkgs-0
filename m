From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Wed, 07 Oct 2026 21:07:38 +0000
Message-ID: <564651.c6046874283@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6046874283
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I haven't looked at the performance impact at all - especially if this pattern were to spread to other builders that should be checked first.
