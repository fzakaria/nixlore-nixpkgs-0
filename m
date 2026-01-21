From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{gnome,plasma}: `xdg-desktop-portal` times out after switching between DEs
Date: Wed, 21 Jan 2026 02:13:22 +0000
Message-ID: <482133.c3775799198@nixpkgs.nixlore.dev>
In-Reply-To: <482133@nixpkgs.nixlore.dev>
References: <482133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482133#issuecomment-3775799198
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, by default, systemd-user stops in 10s. If you switch between DEs faster, you could have services from previous session still running.
