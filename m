From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: switch to gnutls
Date: Fri, 25 Sep 2026 20:48:40 +0000
Message-ID: <563817.r5322562635@nixpkgs.nixlore.dev>
In-Reply-To: <563817@nixpkgs.nixlore.dev>
References: <563817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563817#pullrequestreview-5322562635
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Idea sounds good to me as well, thanks!

- Diff LGTM
- Verified that `libsecret` builds on `x86_64-linux`, including when overridden with `withTpm2Tss = true;` and with both `withTpm2Tss = true;` and `abrmdSupport = true;`
- Verified basic functionality of the `secret-tool` binary in all three cases on `x86_64-linux`
- Verified that `seahorse` (revdep) builds and verified basic functionality of it on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
