From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phd2: fix build, use system libraries
Date: Sat, 11 Oct 2025 17:59:48 +0000
Message-ID: <450835.c3393549339@nixpkgs.nixlore.dev>
In-Reply-To: <450835@nixpkgs.nixlore.dev>
References: <450835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450835#issuecomment-3393549339
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very most likely, cmake4 didn't broke the build, but still thanks for the patch.

It broke the bundled gtest which had `cmake_minimum_required(VERSION 2.6.2)`. That is why I changed it to use the system packages where possible.

Thanks for merging it!
