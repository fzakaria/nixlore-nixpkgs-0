From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vscode: 1.142.0 -> 1.144.0
Date: Mon, 02 Nov 2026 19:33:19 +0000
Message-ID: <580502.rc4446833598@nixpkgs.nixlore.dev>
In-Reply-To: <580502.rc4422386406@nixpkgs.nixlore.dev>
References: <580502@nixpkgs.nixlore.dev> <580502.rc4422386406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580502#discussion_r4446833598
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -24,7 +24,6 @@ let
>    plat =
>      {
>        x86_64-linux = "linux-x64";
> -      x86_64-darwin = "darwin";

I changed the PR title a bit to indicate this is a backport PR. LGTM, thanks!
