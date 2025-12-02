From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: ssh-agent integration stopped working
Date: Tue, 02 Dec 2025 13:58:00 +0000
Message-ID: <467096.c3602210196@nixpkgs.nixlore.dev>
In-Reply-To: <467096@nixpkgs.nixlore.dev>
References: <467096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467096#issuecomment-3602210196
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, thanks for letting us know about the SSH agent issue.

Unfortunately, there's little we can do. Nixpkgs is only responsible for the package itself, and it seems there is a bug with the home-manager module, which we do not maintain and have no control over.

Please file this issue against the Home Manager project instead.
