From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] openutau: 0.1.529 -> 0.1.565
Date: Thu, 04 Dec 2025 08:19:15 +0000
Message-ID: <467767.c3610820308@nixpkgs.nixlore.dev>
In-Reply-To: <467767@nixpkgs.nixlore.dev>
References: <467767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467767#issuecomment-3610820308
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reasoning to port this package to the latest stable release is twofold:
1) The package has received sizeable changes since the last version in Nixpkgs which streamline the package itself and add new features.
2) Without the dependency `libXi`, the old package will still run into the issues with the inability to render right-click menu, making a lot of the software's features unusable without crutches.
