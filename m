From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.nixos: pass through `lib`
Date: Sat, 07 Mar 2026 15:32:22 +0000
Message-ID: <457506.c4016714072@nixpkgs.nixlore.dev>
In-Reply-To: <457506@nixpkgs.nixlore.dev>
References: <457506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457506#issuecomment-4016714072
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of what you think of whether modifying lib is good or bad, or whether nixos should be exposed from pkgs or not, all of that is true now. I believe the simple fact of the matter is that the current behavior is confusing.

I've stumbled upon this when I overlayed `lib` with a compatibility shim which is a scenario you can't solve using specialArgs etc., only for this modification being silently dropped as soon as we cross over into NixOS.
