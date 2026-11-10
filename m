From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Tue, 10 Nov 2026 14:00:59 +0000
Message-ID: <548520.c6769297597@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#issuecomment-6769297597
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good. I’d like to see tests enabled unconditionally. Once that’s done, it’s ready to merge.

https://github.com/NixOS/nixpkgs/pull/574002 updated the hook to work on Darwin. I’d like to enable tests where we can so that when people (or their tools) look at how Swift applications are packaged, they also enable tests on Darwin.
