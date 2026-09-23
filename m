From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 23 Sep 2026 18:47:26 +0000
Message-ID: <535319.c5800844547@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5800844547
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing the docs, it's running fine.

EDIT:

after a new `nixos-rebuild switch` (unrelated to crowdsec) I get an error in `crowdsec-setup`:

```
sept. 24 01:12:30 aero-server crowdsec-setup[1362192]: Updating hub...
sept. 24 01:12:30 aero-server crowdsec-setup[1362332]: Error: while setting up trace directory: mkdir /var/lib/crowdsec: file exists
sept. 24 01:12:30 aero-server systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
```
