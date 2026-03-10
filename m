From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No driver found for AMD GPU after recent drop of amdvlk
Date: Tue, 10 Mar 2026 13:47:06 +0000
Message-ID: <498169.c4031505993@nixpkgs.nixlore.dev>
In-Reply-To: <498169@nixpkgs.nixlore.dev>
References: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169#issuecomment-4031505993
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me: https://discourse.nixos.org/t/opengl-breaks-after-25-05-update/65391/31

I had to `sudo chown root:root /` and then ran `sudo systemd-tmpfiles --create --boot`
