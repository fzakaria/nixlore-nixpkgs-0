From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.9.4 -> 2026.10.0
Date: Thu, 08 Oct 2026 15:05:42 +0000
Message-ID: <571402.c6062817709@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402#issuecomment-6062817709
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why update homematicip_local to a beta release?
> 
> we need [SukramJ/homematicip_local@e27dabf#diff-620444211a2e42badd6114507ea80b2964b7985a5fee4d79c68425bea98b5dc5](https://github.com/SukramJ/homematicip_local/commit/e27dabf8e99cbf73a7514c0085176abab6da8a9d#diff-620444211a2e42badd6114507ea80b2964b7985a5fee4d79c68425bea98b5dc5) tests/test_device_action.py to fix the build. I did not want to pick apart the patch.

We can disable the test instead.
