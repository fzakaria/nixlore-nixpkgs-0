From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kate: split kwrite into a separate app
Date: Mon, 20 Apr 2026 18:56:50 +0000
Message-ID: <511733.c4283496507@nixpkgs.nixlore.dev>
In-Reply-To: <511733@nixpkgs.nixlore.dev>
References: <511733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511733#issuecomment-4283496507
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




I get that’s what you want, but what I don’t understand is the issue with leaving the kwrite binary on disk. The size of the actual binary itself considering it shares the bulk of its dependencies with kate means absolutely nothing in the grand scheme of things.
