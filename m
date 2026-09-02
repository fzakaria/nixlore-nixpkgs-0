From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libmodsecurity: migrate to pcre2
Date: Wed, 02 Sep 2026 10:31:01 +0000
Message-ID: <555744.r5088488705@nixpkgs.nixlore.dev>
In-Reply-To: <555744@nixpkgs.nixlore.dev>
References: <555744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555744#pullrequestreview-5088488705
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this is typically the kind that looks risky to backport imo, notably because of the JIT implem of pcre2 tripping MemoryDenyWriteExecute=true systemd hardening.

I say that with little domain expertise, so feel free to dismiss if you know better.
