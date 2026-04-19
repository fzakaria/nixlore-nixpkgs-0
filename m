From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skills-ref: init at 0.1.0-unstable-2026-02-15
Date: Sun, 19 Apr 2026 20:55:13 +0000
Message-ID: <481655.rc3107496431@nixpkgs.nixlore.dev>
In-Reply-To: <481655.rc3107479148@nixpkgs.nixlore.dev>
References: <481655@nixpkgs.nixlore.dev> <481655.rc3107479148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481655#discussion_r3107496431
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skills-ref/package.nix b/pkgs/by-name/sk/skills-ref/package.nix

> Wait a second... this is a library, not an application, right?

I'm primarily interested in the binary:
```
$ nix run .#skills-ref
Usage: skills-ref [OPTIONS] COMMAND [ARGS]...

  Reference library for Agent Skills.

Options:
  --version  Show the version and exit.
  --help     Show this message and exit.

Commands:
  read-properties  Read and print skill properties as JSON.
  to-prompt        Generate <available_skills> XML for agent prompts.
  validate         Validate a skill directory.
```
> P.S. I believe in either case, propagatedBuildInputs should be switched to dependencies.

Agreed and changed.
