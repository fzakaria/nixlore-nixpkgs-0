From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: add check for active user service manager
Date: Mon, 19 Oct 2026 02:01:05 +0000
Message-ID: <575744.c6258053282@nixpkgs.nixlore.dev>
In-Reply-To: <575744@nixpkgs.nixlore.dev>
References: <575744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575744#issuecomment-6258053282
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied this PR to all of my machines and also enabled startSession for systemd-run0, and it's working as expected. STC works fine, and I can see the message about skipping root because the user manager isn't running. Thanks for taking this on! I would also like to see us redo the previous PR now that this is fixed, as it seems good to be aligned with systemd's upstream configuration.
