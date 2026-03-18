From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix cpe string element order
Date: Wed, 18 Mar 2026 05:39:32 +0000
Message-ID: <500461.r3965216980@nixpkgs.nixlore.dev>
In-Reply-To: <500461@nixpkgs.nixlore.dev>
References: <500461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500461#pullrequestreview-3965216980
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From the spec:

> Similar to the URI binding, the formatted string binds the attributes in a WFN in a fixed order, separated by the colon character:
> ```
> cpe:2.3: part : vendor : product : version : update : edition : language : sw_edition : target_sw : target_hw : other
> ```

Reviewed-by: tobim <tobim@users.noreply.github.com>
