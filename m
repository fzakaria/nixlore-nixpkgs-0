From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Sun, 06 Dec 2026 12:02:53 +0000
Message-ID: <515601.c7457060060@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7457060060
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  1. Rename the package from `gnupg_25_experimental` to `gnupg_25`.

I'm fine with either, but my preference is to keep the `_experimental` suffix to clearly indicate to our users the rate of change this branch is seeing. Partial RFC 9980 support in 2.5.24 is an improvement, but the concerns raised by FreePG, @dkg and @dvzrv still apply.

We should also wait for the FreePG 2.5.24 patches to be tagged by them as well. Thanks @peti for getting [an updated patch](https://gitlab.com/freepg/gnupg/-/commit/ddb0a95bd4c6ff7d34a3a3fc0b994f816e9c7880) upstreamed there yesterday.

Let's also go through the changes in #597475, I've had a quick look this morning and there are few things we should consider: Keyserver default, pinentry fix. I'm happy to work on this later today.

Thanks @dstremur for your patience and continued work on this. And yes, let's move this along.
