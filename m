From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 11 Nov 2025 23:29:30 +0000
Message-ID: <458502.rc2516149214@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.0a1256c09cbd@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.0a1256c09cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516149214
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix

I think most of my feedback on this file comes down to: use `lib` instead of re-implementing everything using exclusively `builtins`.

I expect a lot of the simplifications from using lib would remove some of the need for having a separate file in the first place. However, if not you'll need to pass in `lib` as a function argument when importing the file.
