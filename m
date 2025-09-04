From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] jjui: 0.8.8 -> 0.9.2
Date: Thu, 04 Sep 2025 07:47:38 +0000
Message-ID: <438161.c3252359887@nixpkgs.nixlore.dev>
In-Reply-To: <438161@nixpkgs.nixlore.dev>
References: <438161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438161#issuecomment-3252359887
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the application is in beta (`0.x.x` version). Basically, every new release introduces slight modifications to the existing workflow, or breaking changes. I am fine with blocking the backports if we deem that more reasonable, but that also means blocking important fixes (resolving app crashes, fixing loading times for large repositories, etc.) as the application is rapidly evolving. If a user uses a beta application such as `jjui`, they should expect there will be some level of commitment to maintaining `jjui` in a working state. I do not think anyone will dedicate their time to do manual backports with patch cherry-picking.

With that said, what do you think? Should I block the backports when a breaking change is introduced in this case? I am happy to do so if we deem that a better approach.
