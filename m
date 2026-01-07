From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 07 Jan 2026 13:28:35 +0000
Message-ID: <473846.c3718893436@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3718893436
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed srcbot: https://github.com/DieracDelta/srcbot. To test, it should be:

```
cargo run --release \
  -- verify --full-eval \
  --prs 473846 --false-positive \
  --nixpkgs $PATH_TO_LOCAL_NIXPKGS_CHECKOUT
```

but the compute on my machine is occupied. I also only did a couple of spot tests on the --false-positive flag. I will run the checks this weekend when the compute frees up.
