From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vscode: 1.142.0 -> 1.144.0
Date: Mon, 02 Nov 2026 13:24:29 +0000
Message-ID: <580502.rc4442897379@nixpkgs.nixlore.dev>
In-Reply-To: <580502.rc4422386406@nixpkgs.nixlore.dev>
References: <580502@nixpkgs.nixlore.dev> <580502.rc4422386406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580502#discussion_r4442897379
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -24,7 +24,6 @@ let
>    plat =
>      {
>        x86_64-linux = "linux-x64";
> -      x86_64-darwin = "darwin";

Thank you for your feedback @JohnRTitor. I'm still new to (contributing to) nixpkgs, and I appreciate your help. I've updated the PR and squashed everything into a single commit while retaining x86_64-darwin support.

I hope I've fixed your points. Please let me know if anything is still incorrect. 

Thanks for the help!
