From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: build from source
Date: Tue, 19 May 2026 07:15:11 +0000
Message-ID: <521111.c4485313086@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111#issuecomment-4485313086
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To really build ant from source, we probably need to build ant before 1.7.0 -> some version of maven -> junit4 -> ant

last version of maven that can be compiled from ant is 3.3.9. proof of concept: https://github.com/mio-19/repo/blob/1ed0f62006d1d09cb7e8eb1e951c7cf01bc95f6d/libs/maven_3_3_9_ant/package.nix

No, this won't work: maven has so many dependencies.
