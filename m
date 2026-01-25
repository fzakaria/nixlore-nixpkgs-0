From: "frsFallingSand" <frsFallingSand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation: vmware-mount segfaults right away
Date: Sun, 25 Jan 2026 07:15:02 +0000
Message-ID: <433159.c3796125168@nixpkgs.nixlore.dev>
In-Reply-To: <433159@nixpkgs.nixlore.dev>
References: <433159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433159#issuecomment-3796125168
X-GitHub-Login: frsFallingSand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the following to your configuration:
```
virtualisation.vmware.host.enable = true;
```
