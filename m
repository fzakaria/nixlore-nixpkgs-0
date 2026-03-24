From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.taskw-ng: fix build
Date: Tue, 24 Mar 2026 00:12:49 +0000
Message-ID: <501431.rc2978300952@nixpkgs.nixlore.dev>
In-Reply-To: <501431.patch.3f1ae69d93b0@nixpkgs.nixlore.dev>
References: <501431@nixpkgs.nixlore.dev> <501431.patch.3f1ae69d93b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501431#discussion_r2978300952
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taskw-ng/default.nix b/pkgs/development/python-modules/taskw-ng/default.nix
> @@ -44,11 +44,12 @@ buildPythonPackage rec {
> [...]
>    # pythonImportsCheck = [ "taskw_ng" ];
> +  passthru.skipBulkUpdate = true;
>  
>    meta = {
>      description = "Module to interact with the Taskwarrior API";
>      homepage = "https://github.com/bergercookie/taskw-ng";
> -    changelog = "https://github.com/bergercookie/taskw-ng/blob/${src.tag}/CHANGELOG.rst";
> +    changelog = "https://github.com/bergercookie/taskw-ng/blob/${src.rev}/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/bergercookie/taskw-ng/blob/${src.tag}/CHANGELOG.rst";
```
