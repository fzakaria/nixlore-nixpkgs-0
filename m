From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: ProtectHome=yes prevents the config file from be installed in the home directory
Date: Tue, 28 Apr 2026 08:36:56 +0000
Message-ID: <514206.c4333637080@nixpkgs.nixlore.dev>
In-Reply-To: <514206@nixpkgs.nixlore.dev>
References: <514206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514206#issuecomment-4333637080
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until enough people can confirm otherwise, this use case seems far too uncommon to justify changing the default of the module, especially as it'd lessen hardening.

Consider overwriting the value
