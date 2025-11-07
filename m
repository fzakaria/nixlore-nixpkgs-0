From: "DzmingLi" <DzmingLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: 3.19.2.400 -> 3.26.10.400
Date: Fri, 07 Nov 2025 08:16:00 +0000
Message-ID: <458022.c3501223417@nixpkgs.nixlore.dev>
In-Reply-To: <458022@nixpkgs.nixlore.dev>
References: <458022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458022#issuecomment-3501223417
X-GitHub-Login: DzmingLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for updating to 3.26.10.400! I tested the latest version and found that native Wayland mode still crashes with SIGSEGV.
> 
> Thanks for the patch, @DzmingLi.
> 
> I'm encountering other compatibility issues with WeMeet on native Wayland. In addition to the issue you have addressed, the application crashes with a SIGSEGV when accessing the Camera Settings interface. This appears to be related to an EGL direct rendering issue, and I'm currently unable to find a workaround. Are you experiencing similar behavior?

Yes, I am still experiencing similar behavior, #421983 hasn't be fixed yet.
