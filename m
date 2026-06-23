From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] staging-nixos merge for 2026-06-19
Date: Tue, 23 Jun 2026 06:45:09 +0000
Message-ID: <533280.c4776475986@nixpkgs.nixlore.dev>
In-Reply-To: <533280@nixpkgs.nixlore.dev>
References: <533280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533280#issuecomment-4776475986
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that this merge broke two channel-blocking tests (on both platforms):
- `nixosTests.xfce` https://hydra.nixos.org/build/331691870/nixlog/29
  (no maintainers 😢)
- `nixosTests.pantheon` https://hydra.nixos.org/build/331690352/nixlog/37
  maintainers: @davidak @bobby285271

I retried both locally a couple times on this PR's merge and the parent to verify that it really appears to be the trigger, but I don't see _why exactly_ they broke.
