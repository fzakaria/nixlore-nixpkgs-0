From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 00:31:21 +0000
Message-ID: <435345.r3142649479@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#pullrequestreview-3142649479
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks freebsd cross and I expect it'll break freebsd native as well.

Both are working currently on master with https://github.com/NixOS/nixpkgs/pull/435725.
