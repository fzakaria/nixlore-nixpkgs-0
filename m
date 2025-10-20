From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC Beta 2
Date: Mon, 20 Oct 2025 16:24:51 +0000
Message-ID: <452317.r3357132488@nixpkgs.nixlore.dev>
In-Reply-To: <452317@nixpkgs.nixlore.dev>
References: <452317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452317#pullrequestreview-3357132488
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Naive suggestion: If upstream keeps the exact same tag naming for all repos, why not use
```nix
inherit (cosmic-comp) version;
```
on every package?
This could be a bad idea as someone could forget to update the hash of certain packages.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
