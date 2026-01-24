From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spade: 0.13.0 -> 0.16.0
Date: Sat, 24 Jan 2026 18:53:18 +0000
Message-ID: <483389.c3795344570@nixpkgs.nixlore.dev>
In-Reply-To: <483389@nixpkgs.nixlore.dev>
References: <483389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483389#issuecomment-3795344570
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure seems to be spade-surfer-plugin on macos. I tried fixing it properly but failed, The build succeeds however if I `--exclude` it on macos. 

@TheZoq2 It seems you only test spade-surfer-plugin on alpine with musl, may i assume it is not needed on macos? The only difference is that there is no `libspade_surfer_plugin.dylib` being built.
