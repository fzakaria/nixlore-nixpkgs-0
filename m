From: "mikinol" <mikinol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: fix slow startup
Date: Sun, 06 Dec 2026 13:12:48 +0000
Message-ID: <597934.c7457978313@nixpkgs.nixlore.dev>
In-Reply-To: <597934@nixpkgs.nixlore.dev>
References: <597934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597934#issuecomment-7457978313
X-GitHub-Login: mikinol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iI use NixOS with Hyprland
And it seems to be an issue with gtk.iconCache.enable not setting to true on Hyprland
But even with with gtk.iconCache.enable, count of syscalls is still 0.8mil

Thanks for the comment – it helped to find that the problem is not specific to Wireshark.
So I think this PR can be closed
