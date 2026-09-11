From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: remove polkit_gnome dependency
Date: Fri, 11 Sep 2026 09:02:54 +0000
Message-ID: <562184.c5632079082@nixpkgs.nixlore.dev>
In-Reply-To: <562184@nixpkgs.nixlore.dev>
References: <562184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562184#issuecomment-5632079082
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that polkit_gnome isn't actually used by the binary (not in ldd, no pkexec/agent strings).

Tested on **x86_64-linux** and **aarch64-linux**, both build and run fine. Thanks for the cleanup!
