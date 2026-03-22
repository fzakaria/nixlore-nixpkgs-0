From: "any1here" <any1here@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped 148.0.2-2 -> 148.0.2-3
Date: Sun, 22 Mar 2026 16:51:25 +0000
Message-ID: <500810.c4106582733@nixpkgs.nixlore.dev>
In-Reply-To: <500810@nixpkgs.nixlore.dev>
References: <500810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500810#issuecomment-4106582733
X-GitHub-Login: any1here
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hythera Not sure where to report this, but I assume your build is broken because you have not updated your string handling to include the recently added WebGL permission string files.

[Reported to us here](https://codeberg.org/librewolf/issues/issues/2927#issuecomment-11932302) which confirms this to be related to the nixpkg
