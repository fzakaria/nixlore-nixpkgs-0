From: "TerryGarcia" <TerryGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: enable on aarch64-linux
Date: Sun, 21 Dec 2025 13:26:35 +0000
Message-ID: <472745.c3678795225@nixpkgs.nixlore.dev>
In-Reply-To: <472745@nixpkgs.nixlore.dev>
References: <472745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472745#issuecomment-3678795225
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for your contribution. I think it is a good idea to enable support for the aarch64 platform. Your changes look good, but one of the required checks failed. They are the "no PR failures" and the "PR / Lint / treefmt (pull_request_target)" checks.  Look at the logs for more information. I have pulled this out of the logs:

```
Some files are not properly formatted
Please format them by going to the Nixpkgs root directory and running one of:
  nix-shell --run treefmt
  nix develop --command treefmt
  nix fmt
Make sure your branch is up to date with master; rebase if not.
If you're having trouble, please ping @NixOS/nix-formatting
Error: Process completed with exit code 1.
```

So, maybe try that, commit and push the changes, and if the checks pass then I will approve it so we can get this merged.
