From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildUBOOT: allow overriding defconfig with extraConfig
Date: Sat, 18 Apr 2026 18:11:09 +0000
Message-ID: <508662.r4134870923@nixpkgs.nixlore.dev>
In-Reply-To: <508662@nixpkgs.nixlore.dev>
References: <508662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508662#pullrequestreview-4134870923
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This aligns well with my thoughts on what the `extraConfig` parameter should do: allow the end user to add or override contents of the defconfig, and reap all the benefits of the potentially multiple other config options that would enable down the line. This makes the end-user side more terse

Reviewed-by: jmbaur <jmbaur@users.noreply.github.com>
