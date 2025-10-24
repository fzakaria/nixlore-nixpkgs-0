From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem: remove Nix 2.14 shim
Date: Fri, 24 Oct 2025 22:03:33 +0000
Message-ID: <450408.c3445059862@nixpkgs.nixlore.dev>
In-Reply-To: <450408@nixpkgs.nixlore.dev>
References: <450408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450408#issuecomment-3445059862
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Importing `<nixpkgs/lib>` is not gated behind a `nixVersion` check. I don't really see the value in removing such shims and having them can be useful occasionally.
