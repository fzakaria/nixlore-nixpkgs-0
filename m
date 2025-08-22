From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: allow to override ROCM GPU targets
Date: Fri, 22 Aug 2025 16:58:57 +0000
Message-ID: <435263.c3215018815@nixpkgs.nixlore.dev>
In-Reply-To: <435263@nixpkgs.nixlore.dev>
References: <435263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435263#issuecomment-3215018815
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llama-cpp can be built with both ROCM and CUDA enabled at the same time, so it's better not to mix architectures in the same arg.
