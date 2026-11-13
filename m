From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nostr-rs-relay: merge settings instead of overwriting
Date: Fri, 13 Nov 2026 20:03:59 +0000
Message-ID: <585505.rc4568030378@nixpkgs.nixlore.dev>
In-Reply-To: <585505.patch.407ddcd5a76f@nixpkgs.nixlore.dev>
References: <585505@nixpkgs.nixlore.dev> <585505.patch.407ddcd5a76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585505#discussion_r4568030378
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nostr-rs-relay.nix b/nixos/modules/services/web-apps/nostr-rs-relay.nix

Shouldn't this use `cfg.settings.database.data_directory` now, otherwise setting database.data_directory without also setting dataDir will cause them to get out of sync?
