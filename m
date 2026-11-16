From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:45:11 +0000
Message-ID: <589077.rc4589323107@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588507620@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588507620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4589323107
X-GitHub-Login: RaitoBezarius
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

I'd say these processes are special enough to be "out of scope" for this, I hope we don't get to a world where we have to codify this. Staging is usually or already an "advanced contributors" space where there's way more loose norms and adaptation and communication.
