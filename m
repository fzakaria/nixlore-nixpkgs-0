From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: document why it is not packaged from source
Date: Thu, 01 Jan 2026 20:32:07 +0000
Message-ID: <476017.rc2656594731@nixpkgs.nixlore.dev>
In-Reply-To: <476017.patch.5b2ecdfc416c@nixpkgs.nixlore.dev>
References: <476017@nixpkgs.nixlore.dev> <476017.patch.5b2ecdfc416c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476017#discussion_r2656594731
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -1,3 +1,4 @@
> +# dbeaver cannot be packaged from source, see https://github.com/NixOS/nixpkgs/pull/311888

Maybe "cannot" is a bit too strong.
If the lack of dependency pinning is the issue, to solve this I imagine it's possible to create an update script that fetches the latest dependencies and writes them to a json file, possibly patching the java "makefile"s, etc.
This is just a guess as I've not experienced the pain points of building this from source unlike many people, my point is it could be possible in theory but would be hard to do.
```suggestion
# dbeaver doesn't seem feasible to package from source, see https://github.com/NixOS/nixpkgs/pull/311888
```
