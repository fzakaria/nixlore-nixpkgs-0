From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: pURL implementation (#421125)"
Date: Mon, 20 Oct 2025 08:18:28 +0000
Message-ID: <453322.c3421024918@nixpkgs.nixlore.dev>
In-Reply-To: <453322@nixpkgs.nixlore.dev>
References: <453322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453322#issuecomment-3421024918
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can then tell whether it was just these 1-2 broken packages - or whether there were a lot more elsewhere.

I agree that would be helpful. The cplex thing was a huge hack anyway, tbh for that case I would be fine with some bespoke change (like explicitly setting a purl).
