From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 5.2.4 -> 6.1.0, xeus-zmq: 1.3.0 -> 4.1.1
Date: Tue, 10 Nov 2026 01:42:32 +0000
Message-ID: <585241.rc4520170146@nixpkgs.nixlore.dev>
In-Reply-To: <585241.rc4519832870@nixpkgs.nixlore.dev>
References: <585241@nixpkgs.nixlore.dev> <585241.rc4519832870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585241#discussion_r4520170146
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
> @@ -1,26 +1,25 @@
>  {
>    lib,
> -  clangStdenv,

Here's the feedback I got, which I've since followed in the packages I maintain (except for the preexisting mistake in this one):

https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1719127129

Not a blocker but I'd rather just keep it sorted alphabetically
