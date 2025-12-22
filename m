From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Mon, 22 Dec 2025 11:10:39 +0000
Message-ID: <461604.r3603649319@nixpkgs.nixlore.dev>
In-Reply-To: <461604@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#pullrequestreview-3603649319
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

But the swift demangler script requires a swift binary to be present: https://github.com/ghidraninja/ghidra_scripts/blob/99f2a8644a29479618f51e2d4e28f10ba5e9ac48/swift_demangler.py#L28

Why are you removing the swift dependency entirely?
