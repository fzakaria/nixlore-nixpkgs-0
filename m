From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: add instructions for what to do if vulnerability isn't patched
Date: Fri, 06 Nov 2026 00:50:11 +0000
Message-ID: <581435.rc4487823100@nixpkgs.nixlore.dev>
In-Reply-To: <581435.rc4432441944@nixpkgs.nixlore.dev>
References: <581435@nixpkgs.nixlore.dev> <581435.rc4432441944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581435#discussion_r4487823100
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1325,10 +1325,14 @@ Maintainers are encouraged to [subscribe to notifications](https://tracker.secur
> [...]
> -- Is the issue already patched (version up-to-date or patch applied manually) in Nixpkgs's `master` branch?
> +- Has the vulnerability been patched? This information will be the earliest patched version or a code patch in the CVE details;
>    - **No**:
> -    - [Submit a security fix][security-fixes];
> -    - Once the fix is merged into `master`, [submit the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests);
> -  - **Yes**: [Backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).
> -- When the patch has made it into all the relevant branches (`master`, and the vulnerable releases), close the relevant issue(s).
> +    - Submit a PR adding `meta.knownVulnerabilities` for the package, and [backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).

> Are these nuances already documented somewhere?

not sure about that

but if there are dependencies to be moved (and the like) that really is something that should be talked about with someone. No need to make people feel like they have to deal with all of that by themselves.
