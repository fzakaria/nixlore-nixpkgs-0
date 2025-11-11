From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Tue, 11 Nov 2025 10:50:57 +0000
Message-ID: <458599.c3516275585@nixpkgs.nixlore.dev>
In-Reply-To: <458599@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#issuecomment-3516275585
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AlexandreTunstall I was working on doing the same, but ran into the build problem with `hugs`. I'll drop that though if you are going to be updating this derivation

You are more than welcome to remove me from maintainers list, I don't mind either way

To avoid any duplication of efforts, what are your plans with MicroCabal? Once MicroHs was properly bootstrapped my plan was to use that in a MicroCabal derivation that doesn't rely on the prebuilt blob in the MicroHs repository. That would probably require a wrapper or an upstream patch for MicroCabal though as it doesn't have a equivalent of `Paths_MicroHs.hs` that can be overwritten at build time
