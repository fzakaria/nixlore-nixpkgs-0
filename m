From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/aria2: Allow openPorts to be used even when service disabled
Date: Sun, 07 Jun 2026 17:05:50 +0000
Message-ID: <439746.c4643348571@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746#issuecomment-4643348571
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you can, but I just thought the `services.aria2.openPorts = true` would be more straight forward.

The main "issue" here is that you can run aria2 ad-hoc without having the background service enabled and running all the time.

Also the alternative you proposed becomes kinda "difficult" when there are more things that need to go into it (for beginners I mean).

(Also having `services.aria2.openPorts = true;` in the configuration.nix just looks nicer)
