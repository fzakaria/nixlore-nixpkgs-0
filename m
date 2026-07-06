From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-buildx: docker cannot locate docker-buildx binary
Date: Mon, 06 Jul 2026 00:36:40 +0000
Message-ID: <497647.c4888185328@nixpkgs.nixlore.dev>
In-Reply-To: <497647@nixpkgs.nixlore.dev>
References: <497647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497647#issuecomment-4888185328
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarybnicky No luck. I just pulled apart my docker directory and uninstalled ddev, removed the symlink, and did a fresh install and had no success.

Adding a symlink like so fixed the issue again

`ln -s /etc/profiles/per-user/$USER/bin/docker-buildx  $HOME/.docker/cli-plugins/docker-buildx`

It still seems like there is some sort of missing step where the binary isn't being made available at the right time.
