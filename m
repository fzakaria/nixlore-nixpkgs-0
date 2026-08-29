From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sat, 29 Aug 2026 17:43:01 +0000
Message-ID: <547702.rc3887241392@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.5c64ddb7a364@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.5c64ddb7a364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3887241392
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -185,6 +185,7 @@ mapAliases {
>    debian = throw "'debian' has been renamed to/replaced by 'python-debian'"; # Converted to throw 2025-10-29
>    dedupe-pylbfgs = pylbfgs; # added 2026-06-28
>    deepsearch-glm = throw "'deepsearch-glm' has been removed due to lack of upstream maintenance"; # Added 2025-03-04
> +  deezer-python-async = throw "'deezer-python-async' has been removed because Music-Assistant moved to deezer-python-gql which has to be packaged."; # Added 2026-08-21

```suggestion
  deezer-python-async = throw "'deezer-python-async' has been removed because Music-Assistant moved to deezer-python-gql"; # Added 2026-08-21
```
