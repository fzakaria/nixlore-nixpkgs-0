From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xray: Credential Issue
Date: Sun, 01 Feb 2026 06:19:35 +0000
Message-ID: <485836.c3830456325@nixpkgs.nixlore.dev>
In-Reply-To: <485836@nixpkgs.nixlore.dev>
References: <485836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485836#issuecomment-3830456325
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run almost exactly the same configuration without issue, mine is

`services.xray.settingsFile = "/etc/nixos/scripts/config.json";`

can you do `ls -al` in `/etc/nixos/xray` to verify the permissions and so forth?
