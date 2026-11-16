From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 22:00:07 +0000
Message-ID: <589077.rc4592192808@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588507620@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588507620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4592192808
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +> [!NOTE]
> +> Write the reason of the revert in the commit message.
> +> Refer to the pull request or to the commit that you revert.
> +> `This reverts commit <sha>.` alone does not give the reason.
> +
> +There are two timelines.
> +
> +- The change breaks `master` at this moment.

It's fair to say staging is out tof scope, but with the current level of codification this should be written down. Release branches should probably be marked in-scope.
