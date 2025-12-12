From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqb: 2.0.8 -> 2.0.9, modernize, fixes hash mismatch
Date: Fri, 12 Dec 2025 07:05:36 +0000
Message-ID: <468102.c3645201120@nixpkgs.nixlore.dev>
In-Reply-To: <468102@nixpkgs.nixlore.dev>
References: <468102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468102#issuecomment-3645201120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it safe to leave https://github.com/ClusterLabs/libqb/blob/e8dc81b6e8883f2d1916ac066c62e8a3d3353dc9/configure.ac#L822-L852 as-is?
> 
> Yes. The problem is lines containing `$Format`.

`%ct` should be stable
