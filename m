From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev battery change event only sometimes triggers.
Date: Tue, 27 Oct 2026 21:10:04 +0000
Message-ID: <576919.c6453640911@nixpkgs.nixlore.dev>
In-Reply-To: <576919@nixpkgs.nixlore.dev>
References: <576919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576919#issuecomment-6453640911
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not be a nixos specific problem, but instead a limitation of the kernel driver or the embedded controller only sending a signal at those specific percentages.

Maybe try reading the battery charge every few seconds instead in sysfs and using the device with other distributions
