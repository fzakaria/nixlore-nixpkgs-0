From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram-as-tmp: fix boot failure caused by e2fsprogs not available
Date: Wed, 26 Nov 2025 07:56:45 +0000
Message-ID: <465161.c3579940341@nixpkgs.nixlore.dev>
In-Reply-To: <465161@nixpkgs.nixlore.dev>
References: <465161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465161#issuecomment-3579940341
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After revisiting it, I found a much better solution by adding `fs-type` to `boot.supportedFilesystems`. None of your concern should be a problem now :)
