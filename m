From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Wed, 24 Jun 2026 16:35:18 +0000
Message-ID: <534663.r4564115548@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#pullrequestreview-4564115548
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome. The only issue that remains is a [test on `aarch64-darwin`](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/28112948226/job/83244917960#step:6:2871) that requires setting `BRIEFCASE_HOME`, which would hopefully enough. As for `x86_64-darwin`, I suppose we don't have to worry about it too much since it's [going to be deprecated, soon](https://github.com/NixOS/nixpkgs/blob/dc448fd697333ebe8c914c1634a6132e78806570/doc/release-notes/rl-2605.section.md#L53).

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
