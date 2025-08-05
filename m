From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-macsmc-battery: init at 20250713
Date: Tue, 05 Aug 2025 19:10:09 +0000
Message-ID: <431229.c3156285015@nixpkgs.nixlore.dev>
In-Reply-To: <431229@nixpkgs.nixlore.dev>
References: <431229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431229#issuecomment-3156285015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that makes a lot more sense now. 

I think this script doesn't need to be included within nixpkgs as it doesn't even work without changes to a users nixos module configuration. 

https://github.com/maniacx/Battery-Health-Charging/ this GNOME extension is able to do this in addition to tlp and tmpfiles.

This is good to know, I feel comfortable closing this. None of the other scripts within this repository ("asahi-scripts") seemed applicable for nixos.
