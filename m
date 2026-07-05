From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sun, 05 Jul 2026 06:06:30 +0000
Message-ID: <495515.c4885044555@nixpkgs.nixlore.dev>
In-Reply-To: <495515@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#issuecomment-4885044555
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LeSuisse, do you have any further thoughts on this?

Personally, I don’t think `cronet-go` is directly comparable to chromium in this context. Also, considering the functionality of `sing-box` itself, I don’t think this would lead to a major issue. Other proxy protocols may have potential security concerns as well.

It also seems that quite a few users would like to use `naive outbound`, so I think that’s something worth taking into consideration as well.
