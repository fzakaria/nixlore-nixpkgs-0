From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: stop OCR after matching text
Date: Sun, 06 Dec 2026 20:27:23 +0000
Message-ID: <543115.c7464350365@nixpkgs.nixlore.dev>
In-Reply-To: <543115@nixpkgs.nixlore.dev>
References: <543115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543115#issuecomment-7464350365
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I'd like your thoughts on this optimization. (And while I have your attention: Another optimization we can consider is - OCR can be avoided if the image was already processed, so that if nothing changed, we don't spend cycles re-OCRing the same thing.)
