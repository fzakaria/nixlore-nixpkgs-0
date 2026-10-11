From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Sun, 11 Oct 2026 15:10:21 +0000
Message-ID: <564869.c6110431411@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#issuecomment-6110431411
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since I don't think we can actually put a key in nixpkgs and expect that malicious people on the internet won't use it

@hatch01 Unfree packages are not built by hydra and not cached on cache.nixos.org. We would not be "putting a key in nixpkgs", we would just have the code to get the keys from the official wheel after an explicit opt-in (aka downloading a file and unzipping it). The keys would never come from nixos-owned infrastructure. Whether this is allowed or not is a probably a legal grey area, but IANAL and I'm not going to make this decision.

I'd wait for others' opinions before jumping into conclusions.

Given this is bound to cause a lot of discussion before we can reach a consensus, perhaps it might be wise to create a separate PR for the librespot patch, since that's a pretty uncontroversial change.
