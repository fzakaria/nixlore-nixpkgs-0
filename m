From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler-register: patch old glog cmake policy version
Date: Sat, 20 Sep 2025 01:56:59 +0000
Message-ID: <444473.r3247930830@nixpkgs.nixlore.dev>
In-Reply-To: <444473@nixpkgs.nixlore.dev>
References: <444473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444473#pullrequestreview-3247930830
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’m okay with this, but is it only `glog`? If so, perhaps `substituteInPlace` on the vendored `glog` could be an option that will prompt for its own removal once they bump it?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
