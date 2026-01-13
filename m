From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 22:30:02 +0000
Message-ID: <479368.c3746861205@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3746861205
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, it'd be nice if the Hytale icon was also fetched from some stable URL and placed in share/icons I think? so that the desktop item actually shows an icon.

Yes, I was surprised we don't have an icon yet for the desktop file. Currently we download the zip which the built-in updater does, which only contains a single binary. I've ran `binwalk` on it it found a logo-like image, but I'm not sure how reliable is that between updates.

A safer bet seems like downloading the flatpak, but it may be overkill just for a single icon :D
Unfortunately it doesn't have a stable URL yet, there's no version in https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak, so we need to archive it. I just tried it on archive.org but it failed:

https://github.com/user-attachments/assets/5ff1a673-2af1-4c23-8320-333db74977b6
