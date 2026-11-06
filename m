From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: add updateScript
Date: Fri, 06 Nov 2026 18:13:50 +0000
Message-ID: <583413.c6692031363@nixpkgs.nixlore.dev>
In-Reply-To: <583413@nixpkgs.nixlore.dev>
References: <583413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583413#issuecomment-6692031363
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are updating `kubebuilder` with `nix-update` which can update the package just fine without the update script. I personally don't have a strong opinion on this but this isn't *really* necessary. R-ryantm can already update this package just fine, see #561931.
