From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Mon, 29 Sep 2025 19:56:28 +0000
Message-ID: <447043.c3348818949@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3348818949
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet, the `python.spawn` seems to fail with "No such file or directory", not sure why. From the error it looks like it's interpreting the script as a file maybe, for some reason? (The `#!/usr/bin/python3` shebang should have no significance because the script is passed to a Python executable on the command line)

![error](https://github.com/user-attachments/assets/7d7e7a60-2d70-4840-8a97-c15397c66f1b)
