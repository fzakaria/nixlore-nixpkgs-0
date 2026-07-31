From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vorta: 0.11.0 -> 0.11.5
Date: Fri, 31 Jul 2026 14:33:57 +0000
Message-ID: <538979.r4829413610@nixpkgs.nixlore.dev>
In-Reply-To: <538979@nixpkgs.nixlore.dev>
References: <538979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538979#pullrequestreview-4829413610
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apologies, I've seen your email, but it fell through the cracks for other reasons.

Anyways, with checkMeta=true;, the eval fails with

```
       error: undefined variable 'stephsi'
       at /home/ma27/Projects/nixpkgs/pkgs/by-name/vo/vorta/package.nix:107:7:
          106|       ma27
          107|       stephsi
             |       ^
          108|     ];

```
