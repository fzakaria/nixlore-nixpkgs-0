From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixf, nixt, nixd: 2.9.2 -> 2.9.3; build with nixVersions.latest
Date: Wed, 07 Oct 2026 08:23:31 +0000
Message-ID: <565023.c6033991191@nixpkgs.nixlore.dev>
In-Reply-To: <565023@nixpkgs.nixlore.dev>
References: <565023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565023#issuecomment-6033991191
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hey, this breaks evaluation:~~

```
       error: attribute 'libs' missing
       at /nix/store/l9sdkpnv33hmdr49q2nhahph8bpjmc9s-source/pkgs/development/tools/language-servers/nixd/default.nix:26:38:
           25| let
           26|   nixComponents = nixVersions.latest.libs;
             |                                      ^
           27|   common = rec {

```

~~Is this Opus hallucination? I'm using nixos-unstable-small. My CI run log: https://github.com/MidAutumnMoon/TaysiTsuki/actions/runs/37563524555/job/112607131698.~~
