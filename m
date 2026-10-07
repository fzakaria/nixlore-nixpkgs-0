From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvisclient-linux: init at 1.0.1
Date: Wed, 07 Oct 2026 09:35:49 +0000
Message-ID: <565567.c6035188028@nixpkgs.nixlore.dev>
In-Reply-To: <565567@nixpkgs.nixlore.dev>
References: <565567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565567#issuecomment-6035188028
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is statically compiled, so i have used `buildFHSEnv`. But this does mean that when it tries to use pkexec to elevate privileges to install the `.nmconnection` profile, it fails.
This is annoying. But it successfully provisions the necessary certificates beforehand, and stores them in `~/.config/marvisclient/certs`. This lets you use the certificates to connect manually - which is sufficient.
