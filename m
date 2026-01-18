From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Sun, 18 Jan 2026 21:27:12 +0000
Message-ID: <477800.c3765765178@nixpkgs.nixlore.dev>
In-Reply-To: <477800@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#issuecomment-3765765178
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, I was a bit conservative here since the previous attempt caused some issues, but we can indeed add the version too in a follow-up PR.
I think best as a separate inhibitor, because that then allows to remove it again later if we'd ever want to do that.
