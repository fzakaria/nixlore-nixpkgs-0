From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system-path: files from propagated outputs, like `terminfo`, are superceded by their namesakes from `corePackages`
Date: Tue, 18 Nov 2025 19:06:59 +0000
Message-ID: <461348.c3549160315@nixpkgs.nixlore.dev>
In-Reply-To: <461348@nixpkgs.nixlore.dev>
References: <461348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461348#issuecomment-3549160315
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > should we simply include terminfo of terminal emulators in `out`
> 
> nah, Leiser brought a good point why terminfo deserves to be separate

oh i mean to duplicate them in both `out` and `terminfo`, and remove `terminfo` from propagated packages
