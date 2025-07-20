From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scraparr: Init at 2.2.2
Date: Sun, 20 Jul 2025 16:10:30 +0000
Message-ID: <426115.c3094624975@nixpkgs.nixlore.dev>
In-Reply-To: <426115@nixpkgs.nixlore.dev>
References: <426115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426115#issuecomment-3094624975
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we already have exportarr, which might be sufficient for you requirements. But I'd like to hear why we need both of them.

That being said, you want the changes in https://github.com/thecfu/scraparr/pull/110 to reduce the amount of patching in this package.
