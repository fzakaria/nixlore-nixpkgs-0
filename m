From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Winboat: Unable to install docker image
Date: Sun, 18 Jan 2026 08:29:02 +0000
Message-ID: <481256.c3765053715@nixpkgs.nixlore.dev>
In-Reply-To: <481256@nixpkgs.nixlore.dev>
References: <481256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481256#issuecomment-3765053715
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try adding the following to your configuration 

```nix
virtualisation.docker.enable = true;
users.users.YOUR_USERNAME_HERE.extraGroups = ["docker"];
```

rebuild, reboot, and try again (clear out any files created by winboat)
