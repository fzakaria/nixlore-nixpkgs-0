From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Wed, 13 Aug 2025 14:18:32 +0000
Message-ID: <432756.r3116259111@nixpkgs.nixlore.dev>
In-Reply-To: <432756@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#pullrequestreview-3116259111
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this would really be way better suited as a home-manager module (which can be included into your main NixOS configuration), creating systemd user services for the given user.

We don't really have a concept of per-user settings in nixpkgs / NixOS itself.
