From: "thomas725" <thomas725@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.extensions.ms-dotnettools.csdevkit: VSCode Debugger not working/available
Date: Mon, 29 Dec 2025 13:25:07 +0000
Message-ID: <449679.c3696512993@nixpkgs.nixlore.dev>
In-Reply-To: <449679@nixpkgs.nixlore.dev>
References: <449679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449679#issuecomment-3696512993
X-GitHub-Login: thomas725
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might be seeing the same issue. Can't manage to setup a C# development environment on my NixOS machine.. It seems the debugger somehow breaks out of the nix-shell containing the required dotnet sdk + runtime and therefore fails to find those...
