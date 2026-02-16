From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add settings autoGenerateKeys & autoEnrollKeys
Date: Mon, 16 Feb 2026 17:05:43 +0000
Message-ID: <486777.c3909600527@nixpkgs.nixlore.dev>
In-Reply-To: <486777@nixpkgs.nixlore.dev>
References: <486777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486777#issuecomment-3909600527
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this should be replacing `createAndEnrollKeys`, but then we would need an option to customize the flags passed to `sbctl enroll-keys`...

@JohnRTitor @lzcunt  Any thoughts on this?
