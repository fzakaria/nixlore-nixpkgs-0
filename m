From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder-gtk: cannot record, `kms server died or never started`
Date: Wed, 18 Mar 2026 14:48:16 +0000
Message-ID: <500936.c4083129655@nixpkgs.nixlore.dev>
In-Reply-To: <500936@nixpkgs.nixlore.dev>
References: <500936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500936#issuecomment-4083129655
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `The value for the SHELL variable was not found in the /etc/shells file` message does in fact come from pkexec:
https://github.com/user-attachments/assets/1e883017-8bde-4199-8436-22bb9043d04e

@agersant What is the value of `$SHELL` on your system?
@dec05eba I guess gpu-screen-recorder could unset $SHELL (or set it to /bin/sh) before execing pkexec, even though it feels a little weird.
