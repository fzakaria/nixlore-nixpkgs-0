From: "diorman" <diorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable models-dev for x86_64-darwin
Date: Mon, 26 Jan 2026 23:02:43 +0000
Message-ID: <483749.c3802171836@nixpkgs.nixlore.dev>
In-Reply-To: <483749@nixpkgs.nixlore.dev>
References: <483749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483749#issuecomment-3802171836
X-GitHub-Login: diorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi I tried a few things without much luck 😞

The package builds successfully for me locally on an x86_64-darwin machine as-is.

The error appears to originate from [this line](https://github.com/oven-sh/bun/blob/d530ed993d62be7c7f8f01a3d52627b6845dfd93/src/bun.js/api/bun/dns.zig#L1953) but I haven’t been able to trace how we’re hitting that code path.

Happy to try any suggestions. Otherwise, it may make sense to wait for the next Bun release and revisit this then.
