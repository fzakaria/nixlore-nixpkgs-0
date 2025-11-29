From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: agent broken regression from 25.05 to 25.11
Date: Sat, 29 Nov 2025 14:02:45 +0000
Message-ID: <465993.c3591698477@nixpkgs.nixlore.dev>
In-Reply-To: <465993@nixpkgs.nixlore.dev>
References: <465993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465993#issuecomment-3591698477
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it works again if I manually `export SSH_AUTH_SOCK=/run/user/<MYUID>/gnupg/S.gpg-agent.ssh`.
This wasn't necessary in `25.05`.
