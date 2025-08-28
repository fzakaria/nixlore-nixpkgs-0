From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mir: 2.21.1 -> 2.22.0
Date: Thu, 28 Aug 2025 10:27:41 +0000
Message-ID: <437542.c3232917742@nixpkgs.nixlore.dev>
In-Reply-To: <437542@nixpkgs.nixlore.dev>
References: <437542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437542#issuecomment-3232917742
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt the changes to the common Mir expression have an effect on it, but doesn't hurt to check:

@ofborg test lomiri

(as usual, please disregard aarch64 timeouts in these)
