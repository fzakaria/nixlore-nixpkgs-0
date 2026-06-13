From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 13 Jun 2026 18:33:50 +0000
Message-ID: <520522.rc3408410430@nixpkgs.nixlore.dev>
In-Reply-To: <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3408410430
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
> @@ -9,6 +9,7 @@ on:
>  # This is used as fallback without app only.
>  # This happens when testing in forks without setting up that app.

```suggestion
# The pull-requests permission is used as fallback without app only.
# This happens when testing in forks without setting up that app.
# The actions permission is always used.
```
