From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Tue, 21 Oct 2025 07:52:02 +0000
Message-ID: <451118.c3425255910@nixpkgs.nixlore.dev>
In-Reply-To: <451118@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3425255910
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fail to see why this needs to target `staging-next`. But the time-wise difference is small, as staging-next should merge to master this weekend, so we need those fixes anyway even if they're not that much related.

it was because this was still not working without the [tkinter fix ](https://github.com/NixOS/nixpkgs/pull/442184), which was only available on staging-next
