From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rclone: 1.76.0 -> 1.76.1; python3Packages.rclone-python: 0.1.23 -> 0.1.25
Date: Thu, 10 Dec 2026 06:50:09 +0000
Message-ID: <600049.c7577854042@nixpkgs.nixlore.dev>
In-Reply-To: <600049@nixpkgs.nixlore.dev>
References: <600049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600049#issuecomment-7577854042
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

those aarch64-linux tests will never complete in time due to emulation. 

`x86-64-linux` is clean
`aarch64-darwin` has single failure with `filen-desktop` but seems unrelated to rclone update
