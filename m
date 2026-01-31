From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Sat, 31 Jan 2026 21:37:36 +0000
Message-ID: <483356.c3829406142@nixpkgs.nixlore.dev>
In-Reply-To: <483356@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#issuecomment-3829406142
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question regarding a build failure I am experiencing right now while testing my new derivation on darwin using GitHub Actions. It is the same as can be observed in https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3828329619.
To my ignorant eye it looks like this PR could be the cause to the error, as it is the only recent one touching tauri hooks. Please excuse me if I am wrong, it just looks related to me so I figured..
