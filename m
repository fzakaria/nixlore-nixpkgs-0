From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.gtfs-realtime: init at 0.3.2
Date: Tue, 17 Mar 2026 13:50:32 +0000
Message-ID: <498348.rc2946922516@nixpkgs.nixlore.dev>
In-Reply-To: <498348.rc2946199505@nixpkgs.nixlore.dev>
References: <498348@nixpkgs.nixlore.dev> <498348.rc2946199505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498348#discussion_r2946922516
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix

`prometheus_sensor` was the first component ever, it is a pretty normal component all things considered. The `spook` components are special in that they are two components nested in one repository, which we explicitly test so it keeps working.

Ideally we wouldn't pull any more components into here without a good reason to not grow the closure needlessly.
