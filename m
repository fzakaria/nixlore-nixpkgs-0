From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.3.0 -> 1.4.0
Date: Mon, 08 Sep 2025 23:30:03 +0000
Message-ID: <437755.c3268346320@nixpkgs.nixlore.dev>
In-Reply-To: <437755@nixpkgs.nixlore.dev>
References: <437755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437755#issuecomment-3268346320
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their CI runs (and [ran](https://github.com/KhronosGroup/MoltenVK/actions/runs/17100782282/job/48496491567) at the time of the release) with the following commit for headers:

```
$ git tag --contains 088a00d81d1fc30ff77aacf31485871aebec7cb2
v1.4.323
v1.4.324
v1.4.325
v1.4.326
```

We are currently at `v1.4.321.0` in staging (and master). I am not sure if it means we have to include vulkan stack bump here. @reckenrode ? I am not sure these `v` tags are to be used in nixpkgs, the update script we have expects `vulkan-sdk` prefix.
