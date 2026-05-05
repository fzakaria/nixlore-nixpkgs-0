From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add extraPackages
Date: Tue, 05 May 2026 16:37:47 +0000
Message-ID: <514937.c4381195082@nixpkgs.nixlore.dev>
In-Reply-To: <514937@nixpkgs.nixlore.dev>
References: <514937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514937#issuecomment-4381195082
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got feedback that `extraPackages` shouldn't just add to `systemPackages` in general, even though that is the case in many modules such as `lxqt`, `river`, `i3`, `sway`, and probably many more.

I will just close this now. At least this PR serves as a resource for anyone who might think of doing the same thing.
