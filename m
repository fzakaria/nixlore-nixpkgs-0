From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 13:23:45 +0000
Message-ID: <599980.c7587467728@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#issuecomment-7587467728
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210132345.pR2LBwWPxNXRfGTKBBsbhT7Yo7CvfcMVbA-gejvIxjk@z>

That's not enough either, it turns most of the activation script into a single call to nixos-init, but not all of it, and it's still a bash script.
The main blocker there is the etc setup, which will need more work to address.
