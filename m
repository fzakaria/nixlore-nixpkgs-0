From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: unable to log in
Date: Wed, 24 Jun 2026 21:59:08 +0000
Message-ID: <490431.c4794018816@nixpkgs.nixlore.dev>
In-Reply-To: <490431@nixpkgs.nixlore.dev>
References: <490431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490431#issuecomment-4794018816
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that a missing `services.displayManager.defaultSession = "sway"` or your window manager setting solves the problem.

Could this settings somehow be guarded if its null and no compositor has been enabled there should be a warning at least?
