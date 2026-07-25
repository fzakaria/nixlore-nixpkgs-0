From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bolt-launcher: `RS3` is very laggy.
Date: Sat, 25 Jul 2026 14:28:39 +0000
Message-ID: <545511.c5078851357@nixpkgs.nixlore.dev>
In-Reply-To: <545511@nixpkgs.nixlore.dev>
References: <545511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545511#issuecomment-5078851357
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the driver (null) error in the logs, this seems to be related to your NVIDIA driver setup (or missing 32-bit libraries) rather than a package bug.
