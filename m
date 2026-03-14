From: "Compile-Time" <Compile-Time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: 3.0.1 -> 3.1.0
Date: Sat, 14 Mar 2026 08:57:05 +0000
Message-ID: <499363.c4060102412@nixpkgs.nixlore.dev>
In-Reply-To: <499363@nixpkgs.nixlore.dev>
References: <499363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499363#issuecomment-4060102412
X-GitHub-Login: Compile-Time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream released an update in the meantime. Therefore, I'm changing the PR to an package update. Additionally, I also added the udev rules from upstream (I thought this make more sense in a module, but this was an error in my thinking).

This means the PR covers the following:
* Update to 3.1.0
  * This means the patch applied for this package is not needed anymore.
* Add upstream .desktop file
* Add upstream udev rules
