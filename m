From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.nixos: pass through `lib`
Date: Sat, 07 Mar 2026 16:01:35 +0000
Message-ID: <457506.c4016776941@nixpkgs.nixlore.dev>
In-Reply-To: <457506@nixpkgs.nixlore.dev>
References: <457506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457506#issuecomment-4016776941
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm ok. I personally wouldn't mind having shims around. Maybe move them to a separate file or something so they don't have to be loaded on modern Nix. And it'd be best-effort, but open source is pretty good at that.
Especially if the lib maintainers have license to merge without very thorough review, or a separate group of compat maintainers takes care of those functions.
@philiptaron wdyt?
