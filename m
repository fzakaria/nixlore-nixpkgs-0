From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: indicate how to join nixos/nixpkgs-maintainers
Date: Thu, 24 Sep 2026 12:29:38 +0000
Message-ID: <519945.rc4093592639@nixpkgs.nixlore.dev>
In-Reply-To: <519945.patch.470629541d71@nixpkgs.nixlore.dev>
References: <519945@nixpkgs.nixlore.dev> <519945.patch.470629541d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519945#discussion_r4093592639
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -61,7 +61,7 @@ function runChecklist({
>  
>    if (user) {
>      checklist[
> -      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers).`
> +      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) (_see [how to join](https://github.com/nixos/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer)_).`

```suggestion
      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) (_see [how to join](https://github.com/nixos/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer)/[rejoin](https://github.com/NixOS/rfc39-record/blob/main/README.md#requesting-a-new-invitation)_).`
```
