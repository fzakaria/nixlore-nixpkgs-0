From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Fri, 17 Jul 2026 15:18:10 +0000
Message-ID: <534657.c5004733543@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-5004733543
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewzah:
>* nonfree/proprietary software - [claude-code](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/cl/claude-code/package.nix),
>       
>   * ```
>      ~/opt/nixpkgs master ❯ rg -i "license = lib.licenses.unfree" | wc -l
>     967
>     ```

> No, _here_ is where we must make our stand.

I'm sorry if I wasn't clear enough on the free software "angle" here.  The concern is that symlinking `CLAUDE.md -> AGENTS.md` is a direct endorsement of unfree tooling being made by a project for which software freedom is a guiding principal ([source](https://nixos.org/governance/#community-values-choice)).  Because NixOS is a serious project used by a wide variety of people, of course we support unfree software (I like my WiFi just as much as everyone else).  It's about putting a huge, all-caps beacon that says "we specifically support the use of this one proprietary LLM for work here" right in the root directory of our central repository, as opposed to the `AGENTS.md` file, which is (theoretically) going to be read by any agent, free or unfree.  We already have subtle "support" for configuration files for other proprietary programs (like Jetbrains) in the `.gitignore` file, so asking Claude users to create their own `CLAUDE.md` symlink that will be ignored by git operations isn't super farfetched.
