From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wivrn
Date: Sun, 26 Oct 2025 11:27:44 +0000
Message-ID: <455162.c3448438379@nixpkgs.nixlore.dev>
In-Reply-To: <455162@nixpkgs.nixlore.dev>
References: <455162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455162#issuecomment-3448438379
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake 4 update was a while ago though, and WiVRn has built successfully many times since the CMake 4 update.

Edit: It seems that after a bit of looking at the issue tracker, a recent update of [QT to QT 6.10](https://github.com/NixOS/nixpkgs/pull/449572) has broken a lot of packages with similar problems to this one.
