From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 5.2.4 -> 6.1.0, xeus-zmq: 1.3.0 -> 4.1.1
Date: Tue, 10 Nov 2026 01:13:44 +0000
Message-ID: <585241.rc4519951221@nixpkgs.nixlore.dev>
In-Reply-To: <585241.rc4519832870@nixpkgs.nixlore.dev>
References: <585241@nixpkgs.nixlore.dev> <585241.rc4519832870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585241#discussion_r4519951221
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
> @@ -1,26 +1,25 @@
>  {
>    lib,
> -  clangStdenv,

But that would put `stdenv` in the middle of the group, and that seems worse. `lib` and `stdenv` most of the time go first.
