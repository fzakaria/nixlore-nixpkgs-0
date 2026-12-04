From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Copilot's static-PIE tgrep binary segfaults after autoPatchelfHook adds RUNPATH
Date: Fri, 04 Dec 2026 11:50:03 +0000
Message-ID: <593403.c7410621827@nixpkgs.nixlore.dev>
In-Reply-To: <593403@nixpkgs.nixlore.dev>
References: <593403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593403#issuecomment-7410621827
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've upgraded to nixos 26.11 and also hit this
Got around it for now by replacing the vscode tgrep with tgrep from pkgs
