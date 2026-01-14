From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.1.14 -> 1.1.20
Date: Wed, 14 Jan 2026 11:50:11 +0000
Message-ID: <479993.c3749197988@nixpkgs.nixlore.dev>
In-Reply-To: <479993@nixpkgs.nixlore.dev>
References: <479993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479993#issuecomment-3749197988
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is related to `models-dev` not being able to build on `x86_64-darwin` with Bun v1.3.6. The build fails with

```
  > error: Invalid DNS result order.
```

I'll have to look at that separately, and it is most likely not related to this update.
