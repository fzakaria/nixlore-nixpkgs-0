From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.15.0 -> 3.1.16.0
Date: Sat, 01 Aug 2026 11:51:00 +0000
Message-ID: <547978.c5151295909@nixpkgs.nixlore.dev>
In-Reply-To: <547978@nixpkgs.nixlore.dev>
References: <547978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547978#issuecomment-5151295909
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build Blender on aarch64-darwin. However, I can't build Blender with this PR on x86_64 Linux with 64GB of memory.

In previous PRs, I could usually build successfully, and I would only run into OOM errors when compiling two openimageio instances at the same time. But now, compiling just a single openusd throws an error, and I'm not sure why.
