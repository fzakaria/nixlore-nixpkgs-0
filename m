From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Thu, 27 Aug 2026 18:18:48 +0000
Message-ID: <537338.c5443392027@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#issuecomment-5443392027
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laczek14 This PR is against master, so it won’t fix 26.05 on its own. But yeah, this looks like the same issue the PR fixes. I tested the CUDA build on my NVIDIA machine and the library loads correctly there
