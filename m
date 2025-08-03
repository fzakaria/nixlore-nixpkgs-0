From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc/nixosOptionsDoc: fix baseModules cannot be empty
Date: Sun, 03 Aug 2025 08:52:50 +0000
Message-ID: <430354.c3148264483@nixpkgs.nixlore.dev>
In-Reply-To: <430354@nixpkgs.nixlore.dev>
References: <430354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430354#issuecomment-3148264483
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the second example is also broken and needs
> 
> ```
> { config._module.check = false; }
> ```
> 
> added to the module list to work.

Documentation is not really broken. I think we should discuss generally injecting `_module.check = false;` into nixosOptionsDoc, people wouldn't expect their config beeing eagerly checked.
