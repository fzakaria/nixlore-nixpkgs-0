From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut, losslesscut-bin: update to 3.70.2
Date: Wed, 25 Nov 2026 08:01:15 +0000
Message-ID: <592557.c7156513045@nixpkgs.nixlore.dev>
In-Reply-To: <592557@nixpkgs.nixlore.dev>
References: <592557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592557#issuecomment-7156513045
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's super important to keep electron up to date for losslesscut, it's not parsing untrusted html/js.

I interprete it as we don't need additional warnings for `losslosscut-bin`.

> In my ideal world, losslesscut-bin would just be removed, and this question would no longer be relevant.

We can do that after `losslesscut` lands on a stable release and runs on Darwin.

Then I'll ask if @Br1ght0ne want to maintain the source-built `losslesscut` (together with shelvacu and I).
