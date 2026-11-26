From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Thu, 26 Nov 2026 08:27:57 +0000
Message-ID: <570031.rc4705598155@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4704891568@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4704891568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4705598155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

I tend to believe these are too many patches to handle, but we'll see. Note @BugsAplenty that you can resolve most comments I left there, and also keep using the unstable `rev`, and use `fetchpatch` to grab your https://github.com/crayzeewulf/libserial/pull/204 .
