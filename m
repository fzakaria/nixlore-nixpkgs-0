From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cockpit: plugins python versions collision
Date: Tue, 03 Feb 2026 20:53:57 +0000
Message-ID: <486590.c3843624984@nixpkgs.nixlore.dev>
In-Reply-To: <486590@nixpkgs.nixlore.dev>
References: <486590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486590#issuecomment-3843624984
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, the cockpit-zfs package passes through the whole Python virtual environment in cockpitPath so it conflicts with the other packages passing through individual Python libs instead. I'll try make a fix PR tonight.
