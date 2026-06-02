From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Tue, 02 Jun 2026 18:31:43 +0000
Message-ID: <526193.c4605867017@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4605867017
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect they would accept a PR to add rtkit support, though it would be worth asking first

Perhaps we could patch in re-setting the env vars after Hyprland drops the cap_sys_nice? It's hacky but should be a small patch if we save the unset env vars in a separate env var or something in the wrapper.
