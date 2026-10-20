From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: wrapper exports alsa-lib on LD_LIBRARY_PATH to every child process, breaking programs built against an older glibc
Date: Tue, 20 Oct 2026 21:45:01 +0000
Message-ID: <576136.c6302275812@nixpkgs.nixlore.dev>
In-Reply-To: <576136@nixpkgs.nixlore.dev>
References: <576136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576136#issuecomment-6302275812
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this alsa-lib — built against the newest glibc — is put in front of unrelated programs. Any program linked against an older glibc that loads libasound then fails to start

Haven't had the time to read the rest, but FYI glibc compatibility works precisely the opposite way.
