From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: fix build on aarch64-linux
Date: Tue, 08 Dec 2026 09:05:10 +0000
Message-ID: <598815.c7511797473@nixpkgs.nixlore.dev>
In-Reply-To: <598815@nixpkgs.nixlore.dev>
References: <598815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598815#issuecomment-7511797473
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested on Apple M5 and there is an issue. Crash is on CPUs without bf16, when running a build made on the M5. I haven't tried on older ARMs like Pi4, but this generally should be tested on a wider range of ARM devices.
> 
> ```
> 
> ```

Thanks for the report! Would this change the behavior on bf16-capable CPUs?

I think that this is not a blocker for this PR. We can iterate and add support for more CPUs in follow-up PRs.
