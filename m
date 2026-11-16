From: "piyush-1337" <piyush-1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clice: init at 1.0.0
Date: Mon, 16 Nov 2026 18:45:21 +0000
Message-ID: <589075.c6925715745@nixpkgs.nixlore.dev>
In-Reply-To: <589075@nixpkgs.nixlore.dev>
References: <589075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075#issuecomment-6925715745
X-GitHub-Login: piyush-1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are still other [dependencies](https://github.com/clice-io/clice/blob/main/MODULE.bazel) that bazel will try to download over the internet from its private registry as shown [here](https://github.com/clice-io/clice/blob/main/bazel/clice.bazelrc)
