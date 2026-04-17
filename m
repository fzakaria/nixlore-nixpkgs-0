From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Fri, 17 Apr 2026 13:16:33 +0000
Message-ID: <475237.r4129087645@nixpkgs.nixlore.dev>
In-Reply-To: <475237@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#pullrequestreview-4129087645
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some current issues that need to be fixed by the Redox team before we can ship as a platform:
- Remove the dependence on a custom fork of [rust](https://gitlab.redox-os.org/redox-os/rust). Which uses a custom fork of [cargo (used in rust)](https://gitlab.redox-os.org/redox-os/cargo/) and [rust llvm (used in rust)](https://gitlab.redox-os.org/redox-os/llvm-project).
   - Redox team has stated they do want to move to upstream with rust, but are not sure about where they are with that. Matrix message:
      - > auronandace: We do want to move to upstream. Not sure where we are with that.
- Also llvm need to support redox.
- Dependence on nightly features. (Not required, but would reduce the breakages of relibc between rust versions)
