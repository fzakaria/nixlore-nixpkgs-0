From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.bleak: enable darwin build
Date: Tue, 28 Oct 2025 17:27:24 +0000
Message-ID: <456469.c3457642312@nixpkgs.nixlore.dev>
In-Reply-To: <456469@nixpkgs.nixlore.dev>
References: <456469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456469#issuecomment-3457642312
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a quick glance it looks like both of those new packages should be nearly identical to the existing `pyobjc-framework-Cocoa`, since CoreBluetooth and libdispatch are included in the SDK.

I was a little surprised to see that we only have one `pyobjc-framework-*` packaged; maybe there is a reason for that?
