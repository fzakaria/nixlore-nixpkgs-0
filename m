From: "haenoe" <haenoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.9.15 -> 0.10.3
Date: Tue, 21 Apr 2026 14:32:56 +0000
Message-ID: <495824.c4289364550@nixpkgs.nixlore.dev>
In-Reply-To: <495824@nixpkgs.nixlore.dev>
References: <495824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495824#issuecomment-4289364550
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, that was also the error I ran into originally and where I was _very_ confused!
In a project where I use the overlay, I ended up using `overrideAttrs`. However, I do think providing an input is more elegant.
