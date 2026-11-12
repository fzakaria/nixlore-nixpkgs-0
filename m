From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: add more mirrors
Date: Thu, 12 Nov 2026 12:42:24 +0000
Message-ID: <587166.c6823909805@nixpkgs.nixlore.dev>
In-Reply-To: <587166@nixpkgs.nixlore.dev>
References: <587166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587166#issuecomment-6823909805
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[musing] im a little iffy on this in principle, but it might be okay. according to https://support.torproject.org/tor-browser/getting-started/downloading/, these aren't listed as official mirrors, which makes me a little iffy about adding them as a trusted source (and notably, calyx isn't either, nor is it online; we should remove that one). however, given we pin hashes, so long as we're verifying shasums/gpg signing when we're updating (like the script does), this shouldn't necessarily expose folks to additional risk. so i think im fine with this, though im happy to hear additional thoughts from my co-maintainers and will mull on it for a bit.
