From: "MohrJonas" <MohrJonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preflight: init at 1.2.0
Date: Wed, 10 Jun 2026 06:19:35 +0000
Message-ID: <522441.c4667160983@nixpkgs.nixlore.dev>
In-Reply-To: <522441@nixpkgs.nixlore.dev>
References: <522441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522441#issuecomment-4667160983
X-GitHub-Login: MohrJonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I was able to reproduce the `Settings schema 'org.gtk.Settings.FileChooser' is not installed` as well by manually appending the gsettings directories from the nix-store to my `XDG_DATA_DIRS`.
It might also very well be the case that this is a problem in my nixos configuration, just wanted to let you know :D
