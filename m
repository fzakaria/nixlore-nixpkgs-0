From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Tue, 20 Oct 2026 14:26:49 +0000
Message-ID: <569846.rc4326129999@nixpkgs.nixlore.dev>
In-Reply-To: <569846.patch.d51d7bb61b3b@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.patch.d51d7bb61b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4326129999
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix

```suggestion
    version = "0-unstable-2026-10-13";
```
In accordance with `pkgs/README.md`, and because it seems the pinned rev is from that date...?
