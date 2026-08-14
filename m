From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes: ignore PendingDeprecationWarning
Date: Fri, 14 Aug 2026 21:47:40 +0000
Message-ID: <552796.r4941433438@nixpkgs.nixlore.dev>
In-Reply-To: <552796@nixpkgs.nixlore.dev>
References: <552796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552796#pullrequestreview-4941433438
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not follow the recommended change?
```
Use cmap.with_extremes(over=...) or Colormap(over=...) instead.
```
