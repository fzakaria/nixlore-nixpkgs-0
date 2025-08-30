From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 21:23:50 +0000
Message-ID: <438686.rc2312112731@nixpkgs.nixlore.dev>
In-Reply-To: <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.patch.0ba05751f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312112731
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,17 @@ While this potentially can be understood by reading code, PR discussion or upstr
>  Simple package version updates need to include the attribute name, old and new versions, as well as a reference to the release notes or changelog.
>  Package upgrades with more extensive changes require more verbose commit messages.
>  
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> +## Review and Merge conventions
> +
> +Comments on Pull Requests are considered non-blocking by default.
> +Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.

```suggestion
Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.
The reviewer who submits a blocking review should be available for discussion and re-review.
An abandoned review may be dismissed after a reasonable amount of time at the discretion of the merger.
```

I'm not sure about the wording, but I am trying to explain that marking something as blocking implies a responsibility to further engage. You can't just go around blocking PRs and not be around to help resolve them.

(Also, let's try this workflow out!)
