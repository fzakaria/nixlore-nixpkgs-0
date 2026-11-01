From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.custom-css: init at unstable-2026-09-14
Date: Sun, 01 Nov 2026 17:48:07 +0000
Message-ID: <581608.c6561602812@nixpkgs.nixlore.dev>
In-Reply-To: <581608@nixpkgs.nixlore.dev>
References: <581608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581608#issuecomment-6561602812
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> I’m not sure how to correctly run `nixpkgs-review` for `emacsPackages.custom-css`. I suspect it isn’t finding anything because `custom-css` is a set within `emacsPackages`. However, this is my first time using `nixpkgs-review`.

No worries.  For leaf packages (packages not depended by other packages), running `nixpkgs-review` is basically just build that package.  If you still want to run `nixpkgs-review`, you need to pass `--additional-package emacs.pkgs.custom-css`.

---

BTW,  you did not tick `Follows the automation/AI policy`.  Do you use LLM when creating this PR?  If you did not use LLM, you can just tick that.  If you used LLM, please read the link and disclose LLM usage.
