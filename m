From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Sun, 19 Apr 2026 21:14:27 +0000
Message-ID: <433137.c4276834572@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-4276834572
X-GitHub-Login: rgoldberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the developer of mas.

Is there anything wrong with the mas `.pkg` layout? Or are the problems extracting from the mas `.pkg` a problem on your end?

please note that mas 2.2.2 is around a year old; mas 6.0.1 is the current version, which now has platform-specific `.pkg`s that might have a different internal layout / configuration than 2.2.2 (I haven't investigated the internal layout of various versions).

Thanks.
