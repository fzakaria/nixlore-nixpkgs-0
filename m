From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Mon, 16 Feb 2026 11:06:18 +0000
Message-ID: <489469.c3907844287@nixpkgs.nixlore.dev>
In-Reply-To: <489469@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#issuecomment-3907844287
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just gave this a try, but I don't manage to launch my wayland session with this PR applied, whereas it does work without this PR.

I get the following error from niri: `niri::backend::tty: error adding primary node device, display-only devices may not work: Failed to open device: Resource temporarily unavailable (os error 11)`.

I launch niri with `exec kmscon-launch-gui niri-session -l`.
