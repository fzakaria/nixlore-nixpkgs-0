From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "CONTRIBUTING: ban most LLM prose""
Date: Sun, 15 Nov 2026 20:04:13 +0000
Message-ID: <588642.rc4580002869@nixpkgs.nixlore.dev>
In-Reply-To: <588642.patch.f5ebbffb413e@nixpkgs.nixlore.dev>
References: <588642@nixpkgs.nixlore.dev> <588642.patch.f5ebbffb413e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588642#discussion_r4580002869
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -936,12 +936,17 @@ As the inner workings of LLM‐based AI tools cannot be sufficiently understood
> [...]
>  
>  It is not permitted to submit automated contributions without any manual review or intervention, outside of standard community automation.
>  Automation without any manual review must not be used as the sole arbiter of whether to merge a change.
>  
> +## Use of LLM output in prose
> +[use-of-llm-output-in-prose]: #use-of-llm-output-in-prose
> +
> +In general, and subject to the exemptions below, prose in pull request descriptions, comments, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.

I am afraid this will likely be violated, a lot... 

But this is a necessary change IMO.
