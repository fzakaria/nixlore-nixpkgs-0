From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfal2: fix build with gcc 16
Date: Tue, 06 Oct 2026 14:22:03 +0000
Message-ID: <570806.c6018340873@nixpkgs.nixlore.dev>
In-Reply-To: <570806@nixpkgs.nixlore.dev>
References: <570806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570806#issuecomment-6018340873
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the combined changes build. See PR comment https://github.com/NixOS/nixpkgs/pull/570894#issuecomment-6018224500

`gfal2-util.tests` contains automatic functionality tests, and `gfal2.tests` tests if each set of plugin dependencies can be specified separately. If both are build (plus the reverse dependency builds), we are good to go.

Let's merge.
