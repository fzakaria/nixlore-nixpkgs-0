From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-connect: 24.7.25.0 -> 25.9.6.0
Date: Fri, 10 Oct 2025 07:17:21 +0000
Message-ID: <449800.c3388603244@nixpkgs.nixlore.dev>
In-Reply-To: <449800@nixpkgs.nixlore.dev>
References: <449800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449800#issuecomment-3388603244
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately for this add-on in specific, it updates the version to the commit instead of tag. I'm not sure why.

`gitUpdater` works fine, so something is particularly wrong with `nix-update-script`, here.
