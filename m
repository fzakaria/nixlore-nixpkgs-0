From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 01 Oct 2026 18:31:56 +0000
Message-ID: <552103.c5937955089@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5937955089
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- moved `stalwart` test to `stalwart0_15`
- added full test for `stalwart0_16` (incl `stalwart.provision`) based off 0.15's test ( @onny )
- added an option to automatically instruct stalwart to reload its settings at the end of provisioning
