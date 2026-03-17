From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx: split C and Rust versions, Rust 1.0.20 -> 1.1.0, C 1.0.20 -> unstable
Date: Tue, 17 Mar 2026 16:00:14 +0000
Message-ID: <500648.c4076089846@nixpkgs.nixlore.dev>
In-Reply-To: <500648@nixpkgs.nixlore.dev>
References: <500648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500648#issuecomment-4076089846
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`scx_pandemonium` should also be added to the nixos module and `scx_sdt` should be removed from it. I can take care of this in a follow up PR if you'd prefer.

As for the nixos tests, we currently made it so it test what upstream consider "Production ready" scheds, so I think we can skip these two for the time being.

Other than that, LGTM.
