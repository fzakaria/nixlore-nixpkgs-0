From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minidlna: harden systemd service
Date: Mon, 11 May 2026 21:14:31 +0000
Message-ID: <519142.c4425248658@nixpkgs.nixlore.dev>
In-Reply-To: <519142@nixpkgs.nixlore.dev>
References: <519142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519142#issuecomment-4425248658
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be better to detect /home paths in the media_dir list and automatically enable if found?
