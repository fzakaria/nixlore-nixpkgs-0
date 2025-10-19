From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libks: Enable tests, adopt by NGI team
Date: Sun, 19 Oct 2025 14:42:51 +0000
Message-ID: <451960.c3419720189@nixpkgs.nixlore.dev>
In-Reply-To: <451960@nixpkgs.nixlore.dev>
References: <451960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451960#issuecomment-3419720189
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I just noticed that you ran into a SIGSEGV on a _different_ test that me. Hmm… I can't reproduce that SIGSEGV in `testthreadmutex` on my end. Can you?

Here's a log from [community aarch64 build box](https://nix-community.org/community-builders/): [libks-2.0.7.log](https://github.com/user-attachments/files/22990769/libks-2.0.7.log)


> A GDB backtrace with `info threads` of that with a debug build would be great for digging into that.

I have no Idea how to do that
