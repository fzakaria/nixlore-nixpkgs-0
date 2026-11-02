From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.12.3 -> 0.12.5
Date: Mon, 02 Nov 2026 04:08:41 +0000
Message-ID: <581266.rc4438832133@nixpkgs.nixlore.dev>
In-Reply-To: <581266.rc4438818616@nixpkgs.nixlore.dev>
References: <581266@nixpkgs.nixlore.dev> <581266.rc4438818616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581266#discussion_r4438832133
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix

It looks like github isn't rendering suggestions properly again. The line to delete was supposed to be
```
env.NODE_OPTIONS = "--max-old-space-size=8192"
```
