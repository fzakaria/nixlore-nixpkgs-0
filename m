From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] jellyfin{,-web}: 10.11.7 -> 10.11.8
Date: Thu, 23 Apr 2026 06:35:22 +0000
Message-ID: <507426.c4302216535@nixpkgs.nixlore.dev>
In-Reply-To: <507426@nixpkgs.nixlore.dev>
References: <507426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507426#issuecomment-4302216535
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn @niklaskorz @nyanloutre something strage happened. I am using release-25.11, when I did a flake update and rebuild switch my jellyfin is on

https://github.com/user-attachments/assets/7ffc5dd2-18ae-46ee-84b2-de73da9c27f8

I even tried to put to add on `environment.systemPackages` pkgs-unstable.jellyfin-web or pkgs-master, but still shows 10.11.6.

But I don't get to see version of web updated to 10.11.8. Do you see the same? Or do you have any idea of why? This is leading to some problems when I try to manage libraries on the dashboard.
