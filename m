From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: replace `systemdMinimal` with `systemd`
Date: Mon, 15 Dec 2025 19:37:06 +0000
Message-ID: <471084.c3657283776@nixpkgs.nixlore.dev>
In-Reply-To: <471084@nixpkgs.nixlore.dev>
References: <471084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471084#issuecomment-3657283776
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should land this as-is and revisit the closure size later if there's an interest. If there's another attempt to do the switch for `podman`, I'd advise to make a nixos test validating the behavior a requirement for such a change.
