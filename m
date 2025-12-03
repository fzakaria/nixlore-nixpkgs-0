From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Wed, 03 Dec 2025 03:35:24 +0000
Message-ID: <445447.c3604901460@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3604901460
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a change to `libraspberrypi` was merged, but it does not have `-DCMAKE_POLICY_VERSION_MINIMUM` specified when I try to build it. I also do not see it in the cmake flags when I try to build and it produces a failure. The failure I have states that we should set it to 3.5 as well. Why does the flag added not show up in the build that I am trying to attempt, and should it be set to 3.5 instead since the failure states this explicitly?                                                                                                                                                       
https://gist.githubusercontent.com/twstagg/39ce2e123ba27c07f757039948c416b1/raw/379b425c496fc7ae4d8ac8462631daed41accefb/gistfile1.txt
