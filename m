From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.ai-edge-litert
Date: Sat, 04 Jul 2026 04:10:44 +0000
Message-ID: <535894.c4880589889@nixpkgs.nixlore.dev>
In-Reply-To: <535894@nixpkgs.nixlore.dev>
References: <535894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535894#issuecomment-4880589889
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this through Frigate NVR package, which is now failing to build.

This appears to be a structural problem - it relies on a maintainer bumping both *openvino* and *ai-edge-litert* to the same version. Looks like this has happened over the past 5 months, except for this version 2026.2.1.

@mweinelt , what do you think about adding a test to *ai-edge-litert* that validates that nixpkgs has a compatible version of *openvino*?
