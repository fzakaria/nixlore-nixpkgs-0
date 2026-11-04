From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-spawn: 0.2.15 -> 0.3.12
Date: Wed, 04 Nov 2026 07:20:52 +0000
Message-ID: <574091.c6625100870@nixpkgs.nixlore.dev>
In-Reply-To: <574091@nixpkgs.nixlore.dev>
References: <574091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574091#issuecomment-6625100870
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 the issue you encountered is due to https://github.com/NixOS/nixpkgs/issues/577387, which is independent of this PR. https://github.com/NixOS/nixpkgs/pull/574271 shows that it has been reverted to 0.15.2 which is working fine. And in https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6542376753 it is stated that it will be upgraded to 0.19.3 after the branch off. So, I think the incus-spawn upgrade to 0.13.2 can go in fine. I'll try to get the merge bot to act on it
