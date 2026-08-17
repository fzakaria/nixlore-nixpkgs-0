From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/fwupd, fwupd: move efi to and populate /run/fwupd-efi
Date: Mon, 17 Aug 2026 17:13:53 +0000
Message-ID: <553136.c5318086487@nixpkgs.nixlore.dev>
In-Reply-To: <553136@nixpkgs.nixlore.dev>
References: <553136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553136#issuecomment-5318086487
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume that you actually ran the fwupd tests before merging?

No, I cherry picked and it booted fine. My apologies,went with my guts and did not test this thoroughly.

> And I'm still not sure if we should override the efi path in the module instead of in the package, so that the standalone package doesn't silently break.

I do not necessarily agree. This is a Nix package, we do a lot these manual patches in packages [here and there](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2Frun+path%3A*.nix&type=code). Feel free to revert, though most patches here are pretty much good bug fixes.
