From: "oenu" <oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode 1.109.2 -> 1.109.4
Date: Tue, 17 Feb 2026 18:37:21 +0000
Message-ID: <491445.rc2818508416@nixpkgs.nixlore.dev>
In-Reply-To: <491445.rc2818178612@nixpkgs.nixlore.dev>
References: <491445@nixpkgs.nixlore.dev> <491445.rc2818178612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491445#discussion_r2818508416
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -24,3 +39,8 @@ done
>  
>  rev=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/git/ref/tags/$latestVersion | jq --raw-output .object.sha)

Sure, [added regex to try and prevent this](https://github.com/NixOS/nixpkgs/pull/491445/changes#diff-ad6979ebf82467cd732611b2ea0fb63e3799d9304747f73fe12e6a7952901171R16)
