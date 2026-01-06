From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lla: fix build with gcc15
Date: Tue, 06 Jan 2026 07:10:06 +0000
Message-ID: <477232.r3629714818@nixpkgs.nixlore.dev>
In-Reply-To: <477232@nixpkgs.nixlore.dev>
References: <477232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477232#pullrequestreview-3629714818
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit surprising for me. Isn't lla fully written in Rust? Why does GCC 15 break things? I would have to investigate this a bit (failing logs on Hydra would help too)
