From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Tue, 10 Feb 2026 23:54:30 +0000
Message-ID: <486609.c3881345421@nixpkgs.nixlore.dev>
In-Reply-To: <486609@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#issuecomment-3881345421
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look! Replacing the package sounds great to me, so we won't be confusing people with broken software.

And in that case should I still keep the new js8call in the `by-name` folder, renaming it to `js8call`, and remove the old one from `applications/radio`? The linter made it seem like we are supposed to go in that direction but I don't really know what's appropriate.
