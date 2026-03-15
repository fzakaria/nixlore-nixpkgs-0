From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-library: 0.0.19 -> 0.0.22
Date: Sun, 15 Mar 2026 17:47:22 +0000
Message-ID: <500055.c4063494296@nixpkgs.nixlore.dev>
In-Reply-To: <500055@nixpkgs.nixlore.dev>
References: <500055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500055#issuecomment-4063494296
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME's GitLab API seems to have some issues / are blocking us from fetching the tarballs sometimes (there is also issue #485701) so using `fetchFromGitLab` seems to be working better. This should also allow for better automatic updates.
