From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 14:26:44 +0000
Message-ID: <454464.c3432651958@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3432651958
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps this issue requires expertise to deal with? 😂

```
src = pkgs.fetchFromGitHub {
  owner = "paperswithcode";
  repo = "model-index";
  rev = "09c7865ab2cbe00827d3af879a2faf7d286cb1b7";
  估计你用了错误的hash 不影响构建，但是构建出来的东西不是model-index
  # hash = "sha256-8WQwgnZcdfbCQm9CjRUKpRfX2Otd9PYMWrDsmArxS4s=";
  hash = "sha256-hBbxv8nmmBrmzVPFbeD18svq0O963np5ZlDp81dFR8s=";
};
```
