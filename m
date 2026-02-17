From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Tue, 17 Feb 2026 12:52:21 +0000
Message-ID: <488523.c3914545216@nixpkgs.nixlore.dev>
In-Reply-To: <488523@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#issuecomment-3914545216
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that systemd-creds is no longer in the PATH for the unit. Grepping through nixpkgs shows that there are other modules doing this.

Only openssh was removed from the path of the manager instance. This should have no effect on systemd-creds in your unit. Can you post an error message?
