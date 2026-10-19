From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 05:20:08 +0000
Message-ID: <575839.r5567231225@nixpkgs.nixlore.dev>
In-Reply-To: <575839@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#pullrequestreview-5567231225
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are some problems that should be addressed first.

1. most of the installCheck phase can be removed and replaced with versionCheckHook
2. nix-specific patches in postPatch should be extracted to a separate file
3. for .desktop, makeDesktopItem and copyDesktopItems can be used
