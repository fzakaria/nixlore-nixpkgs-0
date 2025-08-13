From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vista-fonts: Strip bitmaps out of Calibri and Cambria fonts
Date: Wed, 13 Aug 2025 09:21:49 +0000
Message-ID: <431335.c3182926495@nixpkgs.nixlore.dev>
In-Reply-To: <431335@nixpkgs.nixlore.dev>
References: <431335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431335#issuecomment-3182926495
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of the rules, the fact that the bitmaps are low-quality means that it's best to remove them by default, and let users generate their own (high-quality) bitmaps if they need them.
