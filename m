From: "Chxrryo" <Chxrryo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatapk: Flatpaks starting very slow
Date: Tue, 10 Mar 2026 10:57:47 +0000
Message-ID: <495362.c4030532291@nixpkgs.nixlore.dev>
In-Reply-To: <495362@nixpkgs.nixlore.dev>
References: <495362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495362#issuecomment-4030532291
X-GitHub-Login: Chxrryo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was that there was `catppuccin-papirus-folders` installed multiple times with different overrides.
