From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.7 -> 257.8
Date: Thu, 07 Aug 2025 18:59:28 +0000
Message-ID: <431789.c3165383515@nixpkgs.nixlore.dev>
In-Reply-To: <431789@nixpkgs.nixlore.dev>
References: <431789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431789#issuecomment-3165383515
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ./0018-bootctl-do-not-fail-when-the-same-file-is-updated-mu.patch(only conflicted patch) is not needed because https://github.com/systemd/systemd/pull/33400 has been merged.
I'll remove it.
