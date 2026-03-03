From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: add policy option
Date: Tue, 03 Mar 2026 07:42:25 +0000
Message-ID: <480362.c3989290848@nixpkgs.nixlore.dev>
In-Reply-To: <480362@nixpkgs.nixlore.dev>
References: <480362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480362#issuecomment-3989290848
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2hexed I think you forgot to add the code that creates the `/etc/vscode/policy.json` file?

Furthermore, I believe that you will need to bind the file (`/etc/vscode/policy.json`) to the vscode environment. (e.g., adding `--ro-bind-try /etc/vscode/policy.json /etc/vscode/policy.json` to the extraBwrapArgs in `pkgs/applications/editors/vscode/generic.nix`)
