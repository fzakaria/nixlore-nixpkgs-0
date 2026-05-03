From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 18:22:37 +0000
Message-ID: <482821.rc3178559029@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177225587@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177225587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3178559029
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix b/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
> @@ -1,16 +1,24 @@
> [...]
>  {
>    publisher,
>    name,
>    version,
>    arch ? "",
>    sha256 ? "",
>    hash ? "",
> +  signatureHash ? "",

In the goal of keeping changes limited I didn't touch anything else in here.
