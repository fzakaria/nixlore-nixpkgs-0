From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 00:55:57 +0000
Message-ID: <481484.c3765981923@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3765981923
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any config that cannot be expressed using `settings`? That to me seems to be the only value of `extraConfig`.

I don't particularly mind `extraConfig` existing, but the general feeling of the previous PR from those more competent than I was that it didn't need to exist. 

Making breaking changes is the point of `unstable` (kinda?)?

Not sure we aim to support config evaluating on stable and unstable concurrently?
