From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: audacity
Date: Tue, 29 Jul 2025 11:36:17 +0000
Message-ID: <428792.c3132061465@nixpkgs.nixlore.dev>
In-Reply-To: <428792@nixpkgs.nixlore.dev>
References: <428792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428792#issuecomment-3132061465
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a git bisect and looks like first bad commit is https://github.com/NixOS/nixpkgs/commit/c5e9cbbc8efcfb27ab494f9e8178b292c0f201ff
Not sure what changed, but I'll look into this later

Edit: Narrowed down to https://github.com/Tencent/rapidjson/commit/b1c0c2843fcb2aca9ecc650fc035c57ffc13697c#diff-2f1bcf2729ff7c408adb0c2cc2cfa01602bd5646b05b3e4bc7e46b606035d249R21
