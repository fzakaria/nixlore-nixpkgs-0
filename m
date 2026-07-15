From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 15 Jul 2026 16:14:52 +0000
Message-ID: <534657.rc3588942029@nixpkgs.nixlore.dev>
In-Reply-To: <534657.patch.e358e509f0ae@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.patch.e358e509f0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3588942029
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/AGENTS.md b/AGENTS.md
> @@ -0,0 +1,3 @@
> +Before modifying any files in this repository, please read and comply with the Automation/AI policy in [CONTRIBUTING.md](CONTRIBUTING.md#automationai-policy).
> +
> +Make no mistakes. We love you.

So, I hate to be the fun police, but clearly the second paragraph here doesn’t help to find common ground here. We suggest the following wording:

```suggestion
Every contribution to Nixpkgs must follow the [automation/AI policy](CONTRIBUTING.md#automationai-policy).
```

This matches the wording in the policy itself, and is a simple statement of fact that avoids any suggestion that the person in the loop isn’t ultimately responsible for ensuring that the policy is followed.

For @uninsane’s point about non‐contribution use cases, I would also assume that by focusing on contributions rather than any file modification, this sentence is unlikely to significantly degrade any such use.
