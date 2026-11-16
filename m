From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:33:54 +0000
Message-ID: <589077.rc4589201616@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588721230@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588721230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4589201616
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +
> +> [!IMPORTANT]
> +> If a change works as it was reviewed, and you are not in agreement with it, do not revert it.
> +> Refer to [When committers disagree][merge-disagreement].
> +
> +A revert is justified in the following cases:
> +
> +- The change breaks evaluation, a build, or a NixOS test.

There are a lot of key libraries that are not considered parts of a build system, though.
