From: "shr3yas-k" <shr3yas-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4c: fix build
Date: Fri, 17 Jul 2026 10:11:34 +0000
Message-ID: <542616.c5001940457@nixpkgs.nixlore.dev>
In-Reply-To: <542616@nixpkgs.nixlore.dev>
References: <542616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542616#issuecomment-5001940457
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for working on this!
The new patch file does fix the gcc errors but I end up with these errors on my system.

https://github.com/user-attachments/assets/3abd4812-ca24-4282-a072-1f628ad1d56e

Using the same patchfile, and modifying the code I was able to solve it pretty minimally in #542899
