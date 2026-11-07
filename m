From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jcode: init at 0.99.1
Date: Sat, 07 Nov 2026 11:58:14 +0000
Message-ID: <584320.c6706642115@nixpkgs.nixlore.dev>
In-Reply-To: <584320@nixpkgs.nixlore.dev>
References: <584320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584320#issuecomment-6706642115
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is preferable to do a source build whenever possible, among the reasons being that it is much easier to react to security issues if we can patch the source ourselves.

I noticed that you have not checked the boxes for reviewing our contribution guidelines or ai/llm policy. Please make sure you do that and update the pull request if necessary. 

I'll review again once we have the source build but for now I will just flag that 26.05 was the last release to support x86_64 Darwin, so you probably don't need to bother with it since 26.11 is just around the corner.

Please add yourself as maintainer of the package.
