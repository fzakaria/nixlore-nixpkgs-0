From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gt: 0-unstable-2022-05-08 -> 0-unstable-2025-06-26, libusbgx: 0-unstable-2021-10-31 -> 0.3.0
Date: Thu, 12 Mar 2026 20:52:22 +0000
Message-ID: <453965.c4049975459@nixpkgs.nixlore.dev>
In-Reply-To: <453965@nixpkgs.nixlore.dev>
References: <453965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453965#issuecomment-4049975459
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if I should create separate issue for bug this but running current version leads to error: 

```
usbg_init()  No such file or directory: couldn't init gadget state
 
Unable to initialize libusbg backend_type: Not found (file or directory removed)
```

But as it would be probably solved by PR I just want to mention it would probably solve not only build but also runtime bug.... So it is a bit more important than just build error
