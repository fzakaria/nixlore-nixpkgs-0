From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Wed, 13 May 2026 15:28:14 +0000
Message-ID: <513691.c4442606819@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#issuecomment-4442606819
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would've been useful to mention that a lot of packages have been moved to a different namespace. I'm using something like https://github.com/rumboon/dolphin-overlay (self-written alternative in my nixos config) and this change broke the package, because it (the package) relies on `libsForQt5.kservice` (switch to qt6 version doesn't help). My first instinct about a breaking change like that was to go search for this change in release notes. 
It **is** a breaking change and it must be documented imo.
