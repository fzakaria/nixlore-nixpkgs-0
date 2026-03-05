From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: disable `libcxxhardeningextensive` hardening flag by default
Date: Thu, 05 Mar 2026 15:11:31 +0000
Message-ID: <490358.r3897362591@nixpkgs.nixlore.dev>
In-Reply-To: <490358@nixpkgs.nixlore.dev>
References: <490358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490358#pullrequestreview-3897362591
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On macOS – the supported platform where we use libc++ – the platform default is `libcxxhardeningfast`. Darwin has been significantly behind Linux in recent `staging` cycles. It seems plausible that this could be the cause, so let’s try this.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
