From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.0.185 -> 0.0.194
Date: Sat, 13 Dec 2025 16:41:18 +0000
Message-ID: <470325.c3649607583@nixpkgs.nixlore.dev>
In-Reply-To: <470325@nixpkgs.nixlore.dev>
References: <470325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470325#issuecomment-3649607583
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that old version 0.0.185 gives wrong alerts if a line starts with a number and then has non-ASCII characters.
So, I suggest backporting this change.
