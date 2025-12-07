From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Sun, 07 Dec 2025 21:24:45 +0000
Message-ID: <467286.c3623433065@nixpkgs.nixlore.dev>
In-Reply-To: <467286@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#issuecomment-3623433065
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main change is the freeformType and to accommodate integer and string types. I just added the option descriptions to "be nice" and not dismiss the current way it's done. I can remove all of them and just reference the prostqresql doc on the `ensureClauses` level.
