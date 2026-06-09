From: "MohrJonas" <MohrJonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preflight: init at 1.2.0
Date: Tue, 09 Jun 2026 18:11:48 +0000
Message-ID: <522441.c4662637054@nixpkgs.nixlore.dev>
In-Reply-To: <522441@nixpkgs.nixlore.dev>
References: <522441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522441#issuecomment-4662637054
X-GitHub-Login: MohrJonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried using preflight locally on my own machine. It starts up fine, but as soon as I attempt to open a file chooser, it crashes with the error
`(preflight:208711): GLib-GIO-ERROR **: 20:04:59.680: No GSettings schemas are installed on the system`.
I am on KDE with unstable nixpkgs.
