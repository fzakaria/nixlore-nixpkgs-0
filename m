From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: enable __structuredAttrs
Date: Tue, 19 May 2026 23:28:29 +0000
Message-ID: <520778.r4324054758@nixpkgs.nixlore.dev>
In-Reply-To: <520778@nixpkgs.nixlore.dev>
References: <520778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520778#pullrequestreview-4324054758
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix store make-content-addressed` gives the same path before and after this change, so LGTM. Sad that content-addressed isn't the default and now this change will cause thousands of rebuilds (80k, wow).

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
