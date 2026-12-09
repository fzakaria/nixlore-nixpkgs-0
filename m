From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: switch to finalAttrs and appimageTools.wrapType2
Date: Wed, 09 Dec 2026 17:41:40 +0000
Message-ID: <591813.r6265969174@nixpkgs.nixlore.dev>
In-Reply-To: <591813@nixpkgs.nixlore.dev>
References: <591813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591813#pullrequestreview-6265969174
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is security regression as it switches from using Nixpkgs-provided Electron to the distributed Electron. We keep our Electrons up-to-date with security patches, while upstreams often do not. It also makes it easy to slip through the cracks when an Electron being used goes EOL
