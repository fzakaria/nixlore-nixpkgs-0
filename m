From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: Actually utilize custom CA store
Date: Mon, 20 Jul 2026 16:58:24 +0000
Message-ID: <540702.r4737085797@nixpkgs.nixlore.dev>
In-Reply-To: <540702@nixpkgs.nixlore.dev>
References: <540702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540702#pullrequestreview-4737085797
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks good to me, I verified that it builds on x86-64 Linux. I am slightly worried that this may break Darwin, because similar changes have broken Darwin on the past, but I don’t use it myself and I don’t have access to a machine to test with, so I think we have to rely on a Darwin user to report it in case it breaks.

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
