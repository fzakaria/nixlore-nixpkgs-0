From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Sun, 07 Dec 2025 08:53:43 +0000
Message-ID: <468244.c3621831985@nixpkgs.nixlore.dev>
In-Reply-To: <468244@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#issuecomment-3621831985
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think forgejo-runner supports aarch64 based on https://code.forgejo.org/forgejo/runner#architectures-os and that there's no aarch64 binaries on the release page.

Interesting, I've successfully build it on my Macbook M4 via a Linux VM.
Just the forgejo NixOS test seems broken.

> Please add a note to the release notes that [12.0.0](https://code.forgejo.org/forgejo/runner/releases/tag/v12.0.0) has a breaking change that requires git to be installed on the system as it's no longer inbuilt to the binary.

Done
