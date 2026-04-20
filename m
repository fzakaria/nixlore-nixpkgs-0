From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fw-fanctrl: avoid IFD
Date: Mon, 20 Apr 2026 07:04:58 +0000
Message-ID: <511425.c4278526033@nixpkgs.nixlore.dev>
In-Reply-To: <511425@nixpkgs.nixlore.dev>
References: <511425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511425#issuecomment-4278526033
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
Sorry, but I am not very deep in such nix things. Why is `runCommand` better then the current `configFormat.generate`?

Is `runCommand` executet at build time, and if yes, why is this better than at eval?

I just want to understand this for future commits. :sweat_smile: 

Else the PR seems fine, I will approve, when I understand this. :+1:
