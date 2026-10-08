From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Thu, 08 Oct 2026 20:27:45 +0000
Message-ID: <564651.c6068440062@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6068440062
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh cool, I didn't know that performance stats were available in CI. 

After https://github.com/NixOS/nixpkgs/pull/571730 / https://github.com/NixOS/nixpkgs/pull/571819 have landed on staging I plan on adding similar checks for Rust / Go, and ideally also for Python + structuredAttrs, because we now have that by default as well!

I think @llakala is our resident eval performance guru at the moment? I think I recall something about `throwIf` being worse than direct `if / then / else`, but I'm not sure. Maybe there's some low-hanging fruit there.
