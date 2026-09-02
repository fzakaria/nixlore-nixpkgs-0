From: "hibbes" <hibbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-2-tod1-vfs0090: unbreak
Date: Wed, 02 Sep 2026 12:09:41 +0000
Message-ID: <558389.c5509291370@nixpkgs.nixlore.dev>
In-Reply-To: <558389@nixpkgs.nixlore.dev>
References: <558389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558389#issuecomment-5509291370
X-GitHub-Login: hibbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer, and sorry for the noise. I had replaced the template instead of filling it in. Fixed now: the template is reapplied with the checklist filled in, the commit's AI disclosure was amended to the required `Assisted-by:` trailer, and the two fork patches are now vendored as patch files with origin links (the source repo has been renamed once before, so this also helps long-term reproducibility). A separate first commit adds me to the maintainer list; I own this hardware and intend to keep the package working.

@EnovaMaker: yes. The exact change in this PR, including the `buildInputs` fix, has been exercised end-to-end on a ThinkPad X1 Carbon Gen 4 (`138a:0090`): the device is matched by the driver, enroll and `fprintd-verify` succeed via libfprint's host-side bozorth3 minutiae matching, and pam_fprintd auth works for greetd/login. Good point that a green build can't show this.

One procedural note: GitHub does not let me reopen this PR myself (it was closed by a maintainer), and I am holding back the branch update until it is reopened, because force-pushing the head of a closed PR permanently disables reopening. @RossSmyth could you reopen it? I will push the updated branch and PR description immediately afterwards.

Disclosure: drafted with assistance from Claude Code (Claude Fable 5); reviewed and submitted by me.
