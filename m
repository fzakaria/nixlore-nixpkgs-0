From: "mariusknaust" <mariusknaust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrotpm-tools: 1.1.2 -> 2.0.0
Date: Fri, 27 Nov 2026 13:08:41 +0000
Message-ID: <589920.c7219113126@nixpkgs.nixlore.dev>
In-Reply-To: <589920@nixpkgs.nixlore.dev>
References: <589920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589920#issuecomment-7219113126
X-GitHub-Login: mariusknaust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's off by default as it was a breaking change in systemd but since 261 it has [#542672](https://github.com/NixOS/nixpkgs/pull/542672)
> 
> nitrotpm-tools does not seem to support this separator measurement yet.
> 
> Not a blocker but just wanted to note

Thanks for the note! https://github.com/aws/NitroTPM-Tools/pull/48 adds an opt-in `--systemd-pcrosseparator` flag.
