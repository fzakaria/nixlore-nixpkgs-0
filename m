From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add custome commit message to update script and update
Date: Fri, 21 Aug 2026 16:20:44 +0000
Message-ID: <554995.rc3831876980@nixpkgs.nixlore.dev>
In-Reply-To: <554995.rc3831195516@nixpkgs.nixlore.dev>
References: <554995@nixpkgs.nixlore.dev> <554995.rc3831195516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554995#discussion_r3831876980
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/update.py b/pkgs/applications/networking/instant-messengers/discord/update.py
> @@ -123,10 +123,35 @@ def main():
> [...]
>          f.write("\n")
>  
> +    commitInfo = [{
> +        "attrPath": "discord",
> +        "oldVersion": old_versions["linux-stable"]["version"],
> +        "newVersion": sources["linux-stable"]["version"],
> +        "files": [ sources_path ],
> +        "commitMessage": "discord: update variouse",

Fixed
