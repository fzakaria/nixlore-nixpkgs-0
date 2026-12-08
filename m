From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: 8.8.1 -> 9.0.0
Date: Tue, 08 Dec 2026 13:05:37 +0000
Message-ID: <599235.rc4841181480@nixpkgs.nixlore.dev>
In-Reply-To: <599235.patch.9dbdbca60ea2@nixpkgs.nixlore.dev>
References: <599235@nixpkgs.nixlore.dev> <599235.patch.9dbdbca60ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599235#discussion_r4841181480
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix

The biggest change in v9 is that Recyclarr is now a server+CLI combo. The upstream Docker now runs a permanent HTTP server, and cron is now part of `settings.yml`. See: https://recyclarr.dev/guide/upgrade-guide/v9.0/#cron-schedule 
Since the old way of running `recyclarr sync` is still supported, I haven't changed the module definition. I leave it up to the maintainers to decide whether we want to adopt the upstream way or keep it as is.
