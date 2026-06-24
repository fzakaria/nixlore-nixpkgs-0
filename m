From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Wed, 24 Jun 2026 00:22:14 +0000
Message-ID: <533026.c4784736381@nixpkgs.nixlore.dev>
In-Reply-To: <533026@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026#issuecomment-4784736381
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent here is that nixpkgs’s PAM services will explicitly set `security.pam.services.<name>.userAttention`, so that in NixOS 27.05 enabling fprintd will automatically enable fingerprint authentication for the safe subset of PAM services.
