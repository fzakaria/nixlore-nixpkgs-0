From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 09:20:28 +0000
Message-ID: <600240.c7615871770@nixpkgs.nixlore.dev>
In-Reply-To: <600240@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#issuecomment-7615871770
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package has a dependency on systemd. However, in its current form, it will build in a systemd-free environment—only to end up being non-functional. That is not acceptable.

you do realize that in the exact cases where it would not work (that is: systems with no systemd), adding systemd as a runtime dependency will not make it functional? and it's not anything the package can fix?
