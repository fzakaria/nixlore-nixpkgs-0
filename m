From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: upgrade from qt5 to qt6
Date: Thu, 28 Aug 2025 22:33:33 +0000
Message-ID: <438042.c3235142663@nixpkgs.nixlore.dev>
In-Reply-To: <438042@nixpkgs.nixlore.dev>
References: <438042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438042#issuecomment-3235142663
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So game loading does seem to work here, but aiui qt is only used for the actual retroarch gui as posted by @thiagokokada , not actually the games themselves. So this shouldn't really have changed at all. Changes look trivial enough. Thank you for tackling this. I am not super familiar with retroarch, happy it was this straight-forward :)

Yes, this GUI is kind useless to be honest and I think most people don't even know it exists. I think it would be a good thing to move it to an option instead, but I will not block this PR for this change.
