From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 12.0.2 -> 12.0.4
Date: Tue, 31 Mar 2026 03:17:49 +0000
Message-ID: <502853.c4159579784@nixpkgs.nixlore.dev>
In-Reply-To: <502853@nixpkgs.nixlore.dev>
References: <502853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502853#issuecomment-4159579784
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might as well open a small discussion here - do we even need ghidra-bin? Ghidra package (from source) has been proven to be maintained quite well.

Good point - I'm not aware of any upside to ghidra-bin. However, [a relatively large number of configurations](https://github.com/search?q=ghidra-bin+language%3Anix&type=code) do explicitly use that package (which maybe are just remaining usages from when the binary release was the only one available?).

Since @fabaff's nix-security-box is one of them, maybe they could shed some light on this?
