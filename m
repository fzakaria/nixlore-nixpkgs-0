From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/mautrix: unify bridge modules
Date: Tue, 03 Nov 2026 11:28:58 +0000
Message-ID: <581772.c6602627484@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#issuecomment-6602627484
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103112858.FgCChk1js573OxvAnejP80Xh7N8z-ofijMy_qxaUM-0@z>

After thinking with myself, Matrix-Telegram Python is not supported and should just be dropped and replaced with the Go version.
So I use the occasion of this PR to also update it to be able to unify every module. (even if this implies migrations for the old Matrix-Telegram users if there are some)
