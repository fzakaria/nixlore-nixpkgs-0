From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svp: 4.6.263 -> 4.7.305
Date: Sat, 25 Oct 2025 05:57:45 +0000
Message-ID: <455327.c3445951701@nixpkgs.nixlore.dev>
In-Reply-To: <455327@nixpkgs.nixlore.dev>
References: <455327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455327#issuecomment-3445951701
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest SVP's software protection mechanisms has incompatibility with tmpfs-as-root setup. I found a workaround and am working on it.

Meanwhile, SVP 4.6 is free while SVP 4.7 requires a license key. I'm thinking whether it's beneficial to keep both versions of SVP in nixpkgs in case some users prefer the older free version.
