From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Tue, 28 Oct 2025 04:47:10 +0000
Message-ID: <456076.c3454542758@nixpkgs.nixlore.dev>
In-Reply-To: <456076@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#issuecomment-3454542758
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I think something like `nixpkgs.readOnlyPkgs` or something higher-level would be safer; we're not trying to modify the existing pkgs instance.

I am not 100% sure if we can rely on an option that lives under `config.nixpkgs` or if we need to have a seperate option that is defined by the read-only module. ReadOnly seems to behave weird, which is why ended up `lib.optionalAttrs`.
