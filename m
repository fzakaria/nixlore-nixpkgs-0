From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: ship upstream tmpfiles.d configuration
Date: Sun, 26 Apr 2026 22:01:45 +0000
Message-ID: <513741.c4323106950@nixpkgs.nixlore.dev>
In-Reply-To: <513741@nixpkgs.nixlore.dev>
References: <513741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513741#issuecomment-4323106950
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Didn't build for me.

Hmm.… the cwd seems to be different for the build.
Referencing *$src* seemed to help.
Current version builds for me.
