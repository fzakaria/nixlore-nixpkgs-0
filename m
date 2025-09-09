From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Tue, 09 Sep 2025 19:15:08 +0000
Message-ID: <441204.c3271973059@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3271973059
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Set these packages to `null` without aliases.

FWIW, `null` is treated as a package that is already available and satisfied by doing nothing by build inputs. So missing attribute > `null` for dropped things. Not sure if there are technical limitations preventing this here though.
