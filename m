From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-kiosk: 0.26.1 -> 0.28.1
Date: Wed, 03 Dec 2025 10:17:18 +0000
Message-ID: <466557.c3606094124@nixpkgs.nixlore.dev>
In-Reply-To: <466557@nixpkgs.nixlore.dev>
References: <466557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466557#issuecomment-3606094124
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity, is there a value for this package on Darwin? If this is supposed to be a background Linux server service...

I'm unable to test on a Mac myself, but upstream publishes Darwin builds and the code is platform-neutral Go + a web frontend, so it should work for mac users.
