From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: gnupg -> gnupgMinimal
Date: Thu, 04 Jun 2026 21:04:25 +0000
Message-ID: <527976.c4626090815@nixpkgs.nixlore.dev>
In-Reply-To: <527976@nixpkgs.nixlore.dev>
References: <527976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527976#issuecomment-4626090815
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-vet lint doesn't make sense here. This introduces a minimal version of an existing package. It doesn't make sense to touch the package definition here to add __structuredAttrs (esp. because we would have to go through staging). Bypassing this check and merging.
