From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.prince781.vala: fix vala language server path
Date: Sun, 12 Oct 2025 18:56:47 +0000
Message-ID: <451273.c3395226886@nixpkgs.nixlore.dev>
In-Reply-To: <451273@nixpkgs.nixlore.dev>
References: <451273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451273#issuecomment-3395226886
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks great but instead of hardcoding the executables in `postInstall` i think we could use `lib.getExe` :D
