From: "frsFallingSand" <frsFallingSand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation Segmentation fault
Date: Sun, 25 Jan 2026 07:14:58 +0000
Message-ID: <438338.c3796125077@nixpkgs.nixlore.dev>
In-Reply-To: <438338@nixpkgs.nixlore.dev>
References: <438338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438338#issuecomment-3796125077
X-GitHub-Login: frsFallingSand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the following to your configuration:
```
virtualisation.vmware.host.enable = true;
```
