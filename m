From: "jotasi" <jotasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 21:31:03 +0000
Message-ID: <493934.c3969346634@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969346634
X-GitHub-Login: jotasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah but that's not what OP said. They said just run `machinectl shell` (connecting to the local machine).  Does that also not work for you?

I have the same problem showing up for both, connecting to the local machine and connecting to a container. The journal shows the same PAM related errors. I'll try with explicit 'console.enabled' tomorrow.
