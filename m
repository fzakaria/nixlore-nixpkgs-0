From: "TheNarratorsFrevor" <TheNarratorsFrevor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Sat, 14 Feb 2026 20:37:46 +0000
Message-ID: <490123.c3902480992@nixpkgs.nixlore.dev>
In-Reply-To: <490123@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#issuecomment-3902480992
X-GitHub-Login: TheNarratorsFrevor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d like to propose refining the scope of this patch.
> 
> Version Specificity: This patch should only apply to driver version 590.48.01. The proprietary version of  580.126.09, for example, builds successfully on Kernel 6.19 without any modifications.  Since we see failures of building 580.126.09 due to trying to apply the patch to it, I think it's important to only target the applicable version.
> 
> Module Compatibility: The build failure on Kernel 6.19 affects both the Open and Proprietary flavors of 590.48.01. I have verified that the CachyOS patch applies correctly to both and resolves the build issues for both modules.
> 
> I suggest modifying the PR to target driver version 590.48.01 on 6.19 specifically, rather than applying it broadly to all versions on 6.19. Additionally, the patch should be enabled for both the proprietary and open-source module builds of this version.  I apologize for very unclear prior communication about the applicability to the proprietary module in the issue thread -- I ended up doing a lot more testing after it.


Yes. You are correct, I'll refine the pr in a few hours.
