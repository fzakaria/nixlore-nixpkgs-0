From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Tue, 17 Nov 2026 19:10:46 +0000
Message-ID: <589077.rc4604443777@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588721230@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588721230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4604443777
X-GitHub-Login: Pandapip1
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

I like that. How about

```suggestion
- The change breaks evaluation, a build, or a NixOS test, other than intentional package changes that have intentionally accepted breakage of a small fraction of dependent packages as part of a tradeoff, and with a migration path for those packages to get them working again
```
