From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Sat, 11 Apr 2026 16:52:42 +0000
Message-ID: <508474.r4093904268@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#pullrequestreview-4093904268
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me; the `bootstrapSourceRelease` hack is unpleasant but provided it’s going away I’m fine with having it temporarily. I think we could do better/simpler here, per review comments, and maybe it would be best to do so to avoid introducing an interface under `darwin.*` and then deprecating it by simplifying it, but it’s non‐blocking.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
