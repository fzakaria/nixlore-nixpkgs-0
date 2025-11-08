From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] opensmtpd: 7.6.0p1 -> 7.8.0p0
Date: Sat, 08 Nov 2025 18:19:14 +0000
Message-ID: <457614.c3506773839@nixpkgs.nixlore.dev>
In-Reply-To: <457614@nixpkgs.nixlore.dev>
References: <457614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457614#issuecomment-3506773839
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that that change *is* a security fix, though. Not for that CVE, but for the issue under the "lockspool" heading at https://www.openwall.com/lists/oss-security/2025/10/31/3.

In https://github.com/OpenSMTPD/OpenSMTPD/commit/fc1c10a5e99d07acfd3c8e0e0a5cf3d76aeb4ba0 upstream says "They won't work any more due to pledge restrictions". I'm not entirely sure what that means, but I think that means you would probably need to omit more than that commit.
