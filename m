From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Thu, 28 Aug 2025 22:04:14 +0000
Message-ID: <433833.r3166692823@nixpkgs.nixlore.dev>
In-Reply-To: <433833@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#pullrequestreview-3166692823
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh - `idle` from `python3Full` is now broken:
```
** IDLE can't import Tkinter.
Your Python may not be configured for Tk. **
```
We might have to add tkinter back to it for idle to work?
