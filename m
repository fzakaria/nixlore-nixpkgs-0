From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 22 Aug 2026 10:59:41 +0000
Message-ID: <548099.c5379872132@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5379872132
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is now ready for review.
For version 1.21 there is now a patch that uses the binary distribution form of all npm packages, which is identical to the release version otherwise.

On CEF vs wry/webkitgtk: 
The wry/webkitgtk version currently has no support for calls, which matches upstream sable.
The current release uses CEF.
