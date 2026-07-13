From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: replace os.system with subprocess.run
Date: Mon, 13 Jul 2026 12:26:02 +0000
Message-ID: <541270.c4957917617@nixpkgs.nixlore.dev>
In-Reply-To: <541270@nixpkgs.nixlore.dev>
References: <541270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541270#issuecomment-4957917617
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I ran

```bash
gh workflow run review.yml -R phanirithvij/nixpkgs-review-gha -f pr="541270" -f push-to-cache=false -f x86_64-darwin="no" -f aarch64-darwin="no" -f post-result=true -f aarch64-linux=false -f extra-args="-p nixosTests.limine --build-args=\"-j 1\""
```

the issue was `--build-args=\"-j 1\"` the `=` should instead be a space.
