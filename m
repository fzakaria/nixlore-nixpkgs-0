From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 18:25:13 +0000
Message-ID: <589077.rc4589748348@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588507620@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588507620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4589748348
X-GitHub-Login: niklaskorz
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

Fair point, that's why I already crossed out staging immediately after posting. For the release branches, breakages are arguably worse than for master, at least from an end user perspective. On the other hand, I know of no practical example (but have witnessed plenty of necessary master reverts, especially before the merge queue), so feel free to mark as resolved.
