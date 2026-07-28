From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Misleading Documentation: GitHub issue template "build failures" on evaluation errors
Date: Tue, 28 Jul 2026 14:55:13 +0000
Message-ID: <546498.c5105770347@nixpkgs.nixlore.dev>
In-Reply-To: <546498@nixpkgs.nixlore.dev>
References: <546498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546498#issuecomment-5105770347
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainer for issue templates is me :)

Evaluation errors are very rarely reported as issues; when they are, it's usually user error or intended behaviour, which is why I didn't feel like a separate issue template for them was needed. That said, you raise a good point about Hydra showing successes on unstable but failures on stable. I'd welcome a PR against `.github/ISSUE_TEMPLATES` that explains this.
