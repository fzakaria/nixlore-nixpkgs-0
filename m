From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Fri, 12 Jun 2026 01:06:13 +0000
Message-ID: <526068.r4481572008@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#pullrequestreview-4481572008
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think this is good now if you bring back formatKeyValue. And you could additionally extract the evidently somewhat non-straight-forward condition in primitiveLinesFor so it reads something like `optional (!hasOnlySections && v != null)` with `hasOnlySections = primitives == [] && v != []` (I think that is what I half had in mind and messed it up).
