From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: fix building on darwin
Date: Tue, 05 Aug 2025 22:21:12 +0000
Message-ID: <431276.c3156813092@nixpkgs.nixlore.dev>
In-Reply-To: <431276@nixpkgs.nixlore.dev>
References: <431276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431276#issuecomment-3156813092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One painful reboot into darwin later: I'm considering dropping the overridden openh264 altogether since the mechanism within ruffle seems safe enough and the license details are included within the program.
