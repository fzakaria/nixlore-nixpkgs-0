From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Installation of system with specified root password but with user with no password lead to inability to use sudo in a system
Date: Sat, 21 Mar 2026 11:08:27 +0000
Message-ID: <501702.c4103103381@nixpkgs.nixlore.dev>
In-Reply-To: <501702@nixpkgs.nixlore.dev>
References: <501702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501702#issuecomment-4103103381
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo` doesn't use root's password, that's the whole idea behind it, if you have root credentials, you can just use regular `su`.
